// ==================================================
// THESEUS: THE LABYRINTH OF CRETE
// Level 1 - Entrance Hall
// Phase 1 - Room Rendering
// ==================================================
//
// SCREEN ARCHITECTURE:
// Resolution: 512 x 256 pixels
// Each memory word: 16 horizontal pixels
// Memory words per row: 32
// Screen memory: RAM[16384] - RAM[24575]
//
// VARIABLES:
// counter (RAM[16]): Number of words left to paint
// pointer (RAM[17]): Address of the next screen word
//
// DRAWING RULES:
// M=-1 paints 16 black pixels
// M=0 paints 16 white pixels
// Moving by 1 address moves right
// Moving by 32 addresses moves down
//
// ==================================================


// ==================================================
// SECTION 1 - TOP WALL
// ==================================================

// Initialize counter to 32.
// The top row contains 32 memory words.

@32
D=A
@counter
M=D

// Initialize pointer to the first screen address.

@SCREEN
D=A
@pointer
M=D

(TOP)

// Retrieve the screen address stored inside pointer.
// A=M makes A point directly to screen memory.
// Paint the selected 16 pixels black.

@pointer
A=M
M=-1

// Increase pointer by 1.
// Move to the next horizontal memory word.

@pointer
M=M+1

// Decrease counter by 1.
// Copy the updated counter into D.

@counter
M=M-1
D=M

// Repeat while counter is greater than zero.

@TOP
D;JGT


// ==================================================
// SECTION 2 - BOTTOM WALL
// ==================================================

// Reset counter to 32 memory words.

@32
D=A
@counter
M=D

// Set pointer to the beginning of the last row.
// Address = 16384 + (255 * 32) = 24544.

@24544
D=A
@pointer
M=D

(BOTTOM)

// Paint the current screen word black.

@pointer
A=M
M=-1

// Move horizontally to the right.

@pointer
M=M+1

// Decrease counter and check remaining words.

@counter
M=M-1
D=M

// Repeat until the bottom wall is complete.

@BOTTOM
D;JGT


// ==================================================
// SECTION 3 - LEFT WALL
// ==================================================

// There are 256 screen rows.
// Exclude the already painted top and bottom rows.
// Therefore, counter = 254.

@254
D=A
@counter
M=D

// Begin at the first word of the second row.
// Address = 16384 + 32 = 16416.

@16416
D=A
@pointer
M=D

(LEFT)

// Paint the current screen word black.

@pointer
A=M
M=-1

// Move vertically downward by one row.
// Each row contains 32 memory words.
// pointer = pointer + 32.

@32
D=A
@pointer
M=D+M

// Decrease counter and copy it into D.

@counter
M=M-1
D=M

// Repeat until the left wall is complete.

@LEFT
D;JGT


// ==================================================
// SECTION 4 - RIGHT WALL
// ==================================================

// Reset counter to 254 remaining rows.

@254
D=A
@counter
M=D

// Begin at the last word of the second row.
// Address = 16384 + 32 + 31 = 16447.

@16447
D=A
@pointer
M=D

(RIGHT)

// Paint the current screen word black.

@pointer
A=M
M=-1

// Move vertically downward by one row.

@32
D=A
@pointer
M=D+M

// Decrease counter and check remaining rows.

@counter
M=M-1
D=M

// Repeat until the right wall is complete.

@RIGHT
D;JGT



// ==================================================
// SECTION 5 - CHARACTER RENDERING
// ==================================================
//
// Theseus is 16 pixels wide and 16 pixels tall.
// Each horizontal row occupies one screen memory word.
//
// A binary 1 represents a black pixel.
// A binary 0 represents a white pixel.
//
// playerPosition: Remembers where Theseus starts.
// pointer: Acts as our moving paintbrush.
//
// Moving pointer by 32 moves down one screen row.
//
// ==================================================


// SET THE PLAYER'S STARTING POSITION
//
// Horizontal coordinate: 64 pixels
// Vertical coordinate: 120 pixels
//
// Screen address:
// 16384 + (120 * 32) + (64 / 16) = 20228

@20228          // Select starting screen address
D=A             // Remember the address in D
@playerPosition // Select the player position variable
M=D             // Save the starting address


// PREPARE OUR PAINTBRUSH
//
// Copy playerPosition into pointer.
// This preserves the player's original position
// while pointer moves down during drawing.

@playerPosition // Find the player's position variable
D=M             // Remember the stored screen address
@pointer        // Select our drawing pointer
M=D             // Copy the address into pointer


// ROW 1 - HELMET TOP
// Pixel pattern: 0000011100000000
// Unsigned decimal value: 224

@224            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 2 - HELMET CREST
// Pixel pattern: 0000111110000000
// Unsigned decimal value: 496

@496            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 3 - HELMET
// Pixel pattern: 0001111111000000
// Unsigned decimal value: 1016

@1016            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 4 - FACE
// Pixel pattern: 0001101011000000
// Unsigned decimal value: 856

@856            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 5 - HELMET AND SWORD
// Pixel pattern: 0001111111000001
// Unsigned decimal value: 33784

@31752          // Select pattern magnitude
D=-A            // Remember signed 16-bit pattern
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 6 - NECK AND SWORD
// Pixel pattern: 0000111100000010
// Unsigned decimal value: 16624

@16624            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 7 - SHOULDERS
// Pixel pattern: 0011111111000100
// Unsigned decimal value: 9212

@9212            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 8 - ARMS
// Pixel pattern: 0111111111101000
// Unsigned decimal value: 6142

@6142            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 9 - SHIELD AND SWORD
// Pixel pattern: 1111101111110000
// Unsigned decimal value: 4063

@4063            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 10 - SHIELD AND TORSO
// Pixel pattern: 1111101111000000
// Unsigned decimal value: 991

@991            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 11 - ARMOR
// Pixel pattern: 1111111111000000
// Unsigned decimal value: 1023

@1023            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 12 - WAIST
// Pixel pattern: 0111111110000000
// Unsigned decimal value: 510

@510            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 13 - UPPER LEGS
// Pixel pattern: 0001101100000000
// Unsigned decimal value: 216

@216            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 14 - LEGS
// Pixel pattern: 0001101100000000
// Unsigned decimal value: 216

@216            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 15 - LOWER LEGS
// Pixel pattern: 0001101100000000
// Unsigned decimal value: 216

@216            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address

// Move our paintbrush down one row.

@32             // Select distance to the next row
D=A             // Remember that distance
@pointer        // Find our pointer variable
M=D+M           // Increase pointer by 32


// ROW 16 - FEET
// Pixel pattern: 0011101110000000
// Unsigned decimal value: 476

@476            // Select desired pixel pattern
D=A             // Remember the pattern in D
@pointer        // Find our pointer variable
A=M             // Retrieve the actual screen address
M=D             // Paint the 16 pixels at this address



// ==================================================
// SECTION 6 - LEVEL TITLE
// ==================================================
//
// Letters are drawn using the same bitmap mechanism
// as the Theseus character.
//
// Each decimal value represents a binary pattern.
// Each binary 1 represents a black pixel.
// Each binary 0 represents a white pixel.
//
// ==================================================

// DRAW TEXT: ENTRANCE HALL
// Starting coordinates: x=179, y=18
// Pixel scale: 2
// Each letter is a custom binary pattern.

// Pixel pattern value: 40952
@24584 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@16971 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 63873
@1663 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@16972 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32671
@32671 // Select pixel pattern
D=A // Remember the pattern
@16973 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 34784
@30752 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@16974 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 57729
@7807 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@16975 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65439
@97 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@16976 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32769
@32767 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@16977 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 57729
@7807 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@16978 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 391
@391 // Select pixel pattern
D=A // Remember the pattern
@16979 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@16980 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 40952
@24584 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17003 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 63873
@1663 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17004 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32671
@32671 // Select pixel pattern
D=A // Remember the pattern
@17005 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 34784
@30752 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17006 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 57729
@7807 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17007 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65439
@97 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17008 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32769
@32767 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17009 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 57729
@7807 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17010 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 391
@391 // Select pixel pattern
D=A // Remember the pattern
@17011 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17012 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17035 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33159
@32377 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17036 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17037 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38937
@26599 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17038 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6535
@6535 // Select pixel pattern
D=A // Remember the pattern
@17039 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17040 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17041 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17042 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17043 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17044 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17067 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33159
@32377 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17068 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17069 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38937
@26599 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17070 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6535
@6535 // Select pixel pattern
D=A // Remember the pattern
@17071 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17072 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17073 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17074 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17075 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17076 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17099 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33159
@32377 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17100 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17101 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38937
@26599 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17102 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6535
@6535 // Select pixel pattern
D=A // Remember the pattern
@17103 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17104 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17105 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17106 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17107 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17108 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17131 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33159
@32377 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17132 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17133 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38937
@26599 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17134 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6535
@6535 // Select pixel pattern
D=A // Remember the pattern
@17135 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17136 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17137 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17138 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17139 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17140 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 34808
@30728 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17163 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33177
@32359 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17164 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32641
@32641 // Select pixel pattern
D=A // Remember the pattern
@17165 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 40952
@24584 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17166 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6553
@6553 // Select pixel pattern
D=A // Remember the pattern
@17167 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32640
@32640 // Select pixel pattern
D=A // Remember the pattern
@17168 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17169 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 63999
@1537 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17170 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 415
@415 // Select pixel pattern
D=A // Remember the pattern
@17171 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17172 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 34808
@30728 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17195 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33177
@32359 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17196 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32641
@32641 // Select pixel pattern
D=A // Remember the pattern
@17197 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 40952
@24584 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17198 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6553
@6553 // Select pixel pattern
D=A // Remember the pattern
@17199 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32640
@32640 // Select pixel pattern
D=A // Remember the pattern
@17200 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17201 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 63999
@1537 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17202 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 415
@415 // Select pixel pattern
D=A // Remember the pattern
@17203 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17204 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17227 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33249
@32287 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17228 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17229 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38936
@26600 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17230 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6625
@6625 // Select pixel pattern
D=A // Remember the pattern
@17231 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17232 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17233 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17234 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17235 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17236 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17259 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33249
@32287 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17260 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17261 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38936
@26600 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17262 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6625
@6625 // Select pixel pattern
D=A // Remember the pattern
@17263 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17264 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17265 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17266 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17267 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17268 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17291 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33249
@32287 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17292 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24961
@24961 // Select pixel pattern
D=A // Remember the pattern
@17293 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38936
@26600 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17294 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6625
@6625 // Select pixel pattern
D=A // Remember the pattern
@17295 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17296 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17297 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17298 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17299 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17300 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32792
@32744 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17323 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33249
@32287 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17324 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24961
@24961 // Select pixel pattern
D=A // Remember the pattern
@17325 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38936
@26600 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17326 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6625
@6625 // Select pixel pattern
D=A // Remember the pattern
@17327 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 384
@384 // Select pixel pattern
D=A // Remember the pattern
@17328 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32768
@32767
D=A
D=D+1
@17329 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17330 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 408
@408 // Select pixel pattern
D=A // Remember the pattern
@17331 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 24
@24 // Select pixel pattern
D=A // Remember the pattern
@17332 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 40952
@24584 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17355 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17356 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17357 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38937
@26599 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17358 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 57729
@7807 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17359 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65439
@97 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17360 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32769
@32767 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17361 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17362 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65432
@104 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17363 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 8185
@8185 // Select pixel pattern
D=A // Remember the pattern
@17364 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 40952
@24584 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17387 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17388 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 33153
@32383 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17389 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 38937
@26599 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17390 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 57729
@7807 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17391 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65439
@97 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17392 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 32769
@32767 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17393 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 6529
@6529 // Select pixel pattern
D=A // Remember the pattern
@17394 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65432
@104 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17395 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 8185
@8185 // Select pixel pattern
D=A // Remember the pattern
@17396 // Select screen address
M=D // Paint the 16 pixels


// DRAW TEXT: THESEUS
// Starting coordinates: x=174, y=40
// Pixel scale: 4
// Each letter is a custom binary pattern.

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17674 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17675 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17676 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17677 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17678 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17679 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17680 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17681 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17682 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17683 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65532
@4 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17684 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17685 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17706 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17707 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17708 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17709 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17710 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17711 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17712 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17713 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17714 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17715 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65532
@4 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17716 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17717 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17738 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17739 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17740 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17741 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17742 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17743 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17744 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17745 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17746 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17747 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65532
@4 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17748 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17749 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17770 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17771 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17772 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17773 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17774 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17775 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17776 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17777 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 963
@963 // Select pixel pattern
D=A // Remember the pattern
@17778 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17779 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65532
@4 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17780 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17781 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17803 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17804 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17805 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17806 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17807 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17808 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17809 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17810 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17811 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17812 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17835 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17836 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17837 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17838 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17839 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17840 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17841 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17842 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17843 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17844 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17867 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17868 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17869 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17870 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17871 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17872 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17873 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17874 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17875 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17876 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17899 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17900 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17901 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17902 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17903 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17904 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17905 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17906 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17907 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17908 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17931 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17932 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17933 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17934 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17935 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17936 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17937 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17938 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17939 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17940 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17963 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17964 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17965 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17966 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17967 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17968 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17969 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17970 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17971 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17972 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17995 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17996 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@17997 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@17998 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@17999 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18000 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18001 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18002 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18003 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18004 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18027 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18028 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18029 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18030 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18031 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18032 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18033 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18034 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18035 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18036 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18059 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65472
@64 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18060 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18061 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18062 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64512
@1024 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18063 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18064 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18065 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18066 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18067 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16380
@16380 // Select pixel pattern
D=A // Remember the pattern
@18068 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18091 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65472
@64 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18092 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18093 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18094 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64512
@1024 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18095 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18096 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18097 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18098 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18099 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16380
@16380 // Select pixel pattern
D=A // Remember the pattern
@18100 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18123 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65472
@64 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18124 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18125 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18126 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64512
@1024 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18127 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18128 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18129 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18130 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18131 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16380
@16380 // Select pixel pattern
D=A // Remember the pattern
@18132 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18155 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65472
@64 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18156 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50175
@15361 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18157 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18158 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64512
@1024 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18159 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18160 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18161 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18162 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18163 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16380
@16380 // Select pixel pattern
D=A // Remember the pattern
@18164 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18187 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18188 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18189 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18190 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18192 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18193 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18194 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18195 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18196 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18197 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18219 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18220 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18221 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18222 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18224 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18225 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18226 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18227 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18228 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18229 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18251 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18252 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18253 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18254 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18256 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18257 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18258 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18259 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18260 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18261 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18283 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18284 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18285 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18286 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18288 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18289 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18290 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18291 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18292 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18293 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18315 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18316 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18317 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18318 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18320 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18321 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18322 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18323 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18324 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18325 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18347 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18348 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18349 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18350 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18352 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18353 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18354 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18355 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18356 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18357 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18379 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18380 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18381 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18382 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18384 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18385 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18386 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18387 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18388 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18389 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18411 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18412 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18413 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18414 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18416 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18417 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18418 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18419 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49152
@16384 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18420 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 3
@3 // Select pixel pattern
D=A // Remember the pattern
@18421 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18443 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18444 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18445 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18446 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65475
@61 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18447 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18448 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18449 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18450 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18451 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18452 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18475 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18476 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18477 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18478 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65475
@61 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18479 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18480 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18481 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18482 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18483 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18484 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18507 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18508 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18509 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18510 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65475
@61 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18511 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18512 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18513 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18514 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18515 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18516 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18539 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 960
@960 // Select pixel pattern
D=A // Remember the pattern
@18540 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 50112
@15424 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18541 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18542 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65475
@61 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18543 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18544 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18545 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 64515
@1021 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18546 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 49215
@16321 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@18547 // Select screen address
M=D // Paint the 16 pixels

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember the pattern
@18548 // Select screen address
M=D // Paint the 16 pixels


// ==================================================
// SECTION 7 - STONE WALL TEXTURE
// ==================================================
// Walls are 16 pixels thick.
// Three brick rows followed by one white row.
// Alternate brick patterns to stagger the stones.
// Pattern A: -2
// Pattern B: -257
// White separation: 0

// TOP WALL - ROW 1
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16384 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_0)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_0
D;JGT // Repeat until row is complete

// TOP WALL - ROW 2
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16416 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_1)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_1
D;JGT // Repeat until row is complete

// TOP WALL - ROW 3
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16448 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_2)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_2
D;JGT // Repeat until row is complete

// TOP WALL - ROW 4
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16480 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_3)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_3
D;JGT // Repeat until row is complete

// TOP WALL - ROW 5
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16512 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_4)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_4
D;JGT // Repeat until row is complete

// TOP WALL - ROW 6
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16544 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_5)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_5
D;JGT // Repeat until row is complete

// TOP WALL - ROW 7
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16576 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_6)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_6
D;JGT // Repeat until row is complete

// TOP WALL - ROW 8
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16608 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_7)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_7
D;JGT // Repeat until row is complete

// TOP WALL - ROW 9
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16640 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_8)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_8
D;JGT // Repeat until row is complete

// TOP WALL - ROW 10
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16672 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_9)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_9
D;JGT // Repeat until row is complete

// TOP WALL - ROW 11
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16704 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_10)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_10
D;JGT // Repeat until row is complete

// TOP WALL - ROW 12
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16736 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_11)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_11
D;JGT // Repeat until row is complete

// TOP WALL - ROW 13
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16768 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_12)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_12
D;JGT // Repeat until row is complete

// TOP WALL - ROW 14
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16800 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_13)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_13
D;JGT // Repeat until row is complete

// TOP WALL - ROW 15
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16832 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_14)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_14
D;JGT // Repeat until row is complete

// TOP WALL - ROW 16
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@16864 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_TOP_15)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_TOP_15
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 1
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24064 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_0)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_0
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 2
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24096 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_1)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_1
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 3
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24128 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_2)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_2
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 4
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24160 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_3)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_3
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 5
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24192 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_4)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_4
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 6
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24224 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_5)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_5
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 7
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24256 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_6)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_6
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 8
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24288 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_7)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_7
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 9
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24320 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_8)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_8
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 10
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24352 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_9)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_9
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 11
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24384 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_10)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_10
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 12
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24416 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_11)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_11
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 13
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24448 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_12)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_12
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 14
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24480 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_13)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_13
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 15
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24512 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_14)
@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_14
D;JGT // Repeat until row is complete

// BOTTOM WALL - ROW 16
@32 // Select number of words
D=A // Remember the number
@counter
M=D // Save the counter

@24544 // Select starting address
D=A
@pointer
M=D // Save our drawing position

(BRICK_BOTTOM_15)
@0 // Select pixel pattern
D=A // Remember the pattern
@pointer // Find our pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@pointer
M=M+1 // Move right one memory word

@counter
M=M-1 // Reduce remaining words
D=M
@BRICK_BOTTOM_15
D;JGT // Repeat until row is complete

// LEFT WALL TEXTURE

@28 // Number of eight-row brick groups
D=A
@counter
M=D

@16896
D=A
@pointer
M=D // Remember starting address

(BRICK_LEFT_LOOP)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@0 // Select pixel pattern
D=A // Remember the pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@0 // Select pixel pattern
D=A // Remember the pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@counter
M=M-1
D=M
@BRICK_LEFT_LOOP
D;JGT // Repeat the brick group

// RIGHT WALL TEXTURE

@28 // Number of eight-row brick groups
D=A
@counter
M=D

@16927
D=A
@pointer
M=D // Remember starting address

(BRICK_RIGHT_LOOP)
@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@2 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@0 // Select pixel pattern
D=A // Remember the pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@257 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@0 // Select pixel pattern
D=A // Remember the pattern
@pointer
A=M // Retrieve screen address
M=D // Paint brick pattern

@32
D=A
@pointer
M=D+M // Move down one row

@counter
M=M-1
D=M
@BRICK_RIGHT_LOOP
D;JGT // Repeat the brick group

// ==================================================
// SECTION 8 - GREEK PILLARS
// ==================================================
// Each pillar is 32 pixels wide and 40 pixels tall.
// Each row occupies two adjacent memory words.
// Wider patterns form the top and base.
// Narrower patterns form the shaft.

// PILLAR 1
// Starting coordinates: x=128, y=88

// Pillar row 1
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19208 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19209 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 2
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19240 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19241 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 3
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19272 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19273 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 4
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19304 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19305 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 5
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19336 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@19337 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 6
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19368 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@19369 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 7
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19400 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@19401 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 8
@30464 // Select pixel pattern
D=A // Remember the pattern
@19432 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19433 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 9
@30464 // Select pixel pattern
D=A // Remember the pattern
@19464 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19465 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 10
@30464 // Select pixel pattern
D=A // Remember the pattern
@19496 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19497 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 11
@30464 // Select pixel pattern
D=A // Remember the pattern
@19528 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19529 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 12
@30464 // Select pixel pattern
D=A // Remember the pattern
@19560 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19561 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 13
@30464 // Select pixel pattern
D=A // Remember the pattern
@19592 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19593 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 14
@30464 // Select pixel pattern
D=A // Remember the pattern
@19624 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19625 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 15
@30464 // Select pixel pattern
D=A // Remember the pattern
@19656 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19657 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 16
@30464 // Select pixel pattern
D=A // Remember the pattern
@19688 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19689 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 17
@30464 // Select pixel pattern
D=A // Remember the pattern
@19720 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19721 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 18
@30464 // Select pixel pattern
D=A // Remember the pattern
@19752 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19753 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 19
@30464 // Select pixel pattern
D=A // Remember the pattern
@19784 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19785 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 20
@30464 // Select pixel pattern
D=A // Remember the pattern
@19816 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19817 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 21
@30464 // Select pixel pattern
D=A // Remember the pattern
@19848 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19849 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 22
@30464 // Select pixel pattern
D=A // Remember the pattern
@19880 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19881 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 23
@30464 // Select pixel pattern
D=A // Remember the pattern
@19912 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19913 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 24
@30464 // Select pixel pattern
D=A // Remember the pattern
@19944 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19945 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 25
@30464 // Select pixel pattern
D=A // Remember the pattern
@19976 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19977 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 26
@30464 // Select pixel pattern
D=A // Remember the pattern
@20008 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20009 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 27
@30464 // Select pixel pattern
D=A // Remember the pattern
@20040 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20041 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 28
@30464 // Select pixel pattern
D=A // Remember the pattern
@20072 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20073 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 29
@30464 // Select pixel pattern
D=A // Remember the pattern
@20104 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20105 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 30
@30464 // Select pixel pattern
D=A // Remember the pattern
@20136 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20137 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 31
@30464 // Select pixel pattern
D=A // Remember the pattern
@20168 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20169 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 32
@30464 // Select pixel pattern
D=A // Remember the pattern
@20200 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20201 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 33
@30464 // Select pixel pattern
D=A // Remember the pattern
@20232 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20233 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 34
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20264 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@20265 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 35
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20296 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@20297 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 36
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20328 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@20329 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 37
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20360 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20361 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 38
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20392 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20393 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 39
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20424 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20425 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 40
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20456 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20457 // Select screen address
M=D // Paint the 16 pixels

// PILLAR 2
// Starting coordinates: x=352, y=88

// Pillar row 1
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19222 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19223 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 2
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19254 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19255 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 3
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19286 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19287 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 4
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19318 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19319 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 5
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19350 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@19351 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 6
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19382 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@19383 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 7
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19414 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@19415 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 8
@30464 // Select pixel pattern
D=A // Remember the pattern
@19446 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19447 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 9
@30464 // Select pixel pattern
D=A // Remember the pattern
@19478 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19479 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 10
@30464 // Select pixel pattern
D=A // Remember the pattern
@19510 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19511 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 11
@30464 // Select pixel pattern
D=A // Remember the pattern
@19542 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19543 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 12
@30464 // Select pixel pattern
D=A // Remember the pattern
@19574 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19575 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 13
@30464 // Select pixel pattern
D=A // Remember the pattern
@19606 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19607 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 14
@30464 // Select pixel pattern
D=A // Remember the pattern
@19638 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19639 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 15
@30464 // Select pixel pattern
D=A // Remember the pattern
@19670 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19671 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 16
@30464 // Select pixel pattern
D=A // Remember the pattern
@19702 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19703 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 17
@30464 // Select pixel pattern
D=A // Remember the pattern
@19734 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19735 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 18
@30464 // Select pixel pattern
D=A // Remember the pattern
@19766 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19767 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 19
@30464 // Select pixel pattern
D=A // Remember the pattern
@19798 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19799 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 20
@30464 // Select pixel pattern
D=A // Remember the pattern
@19830 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19831 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 21
@30464 // Select pixel pattern
D=A // Remember the pattern
@19862 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19863 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 22
@30464 // Select pixel pattern
D=A // Remember the pattern
@19894 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19895 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 23
@30464 // Select pixel pattern
D=A // Remember the pattern
@19926 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19927 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 24
@30464 // Select pixel pattern
D=A // Remember the pattern
@19958 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19959 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 25
@30464 // Select pixel pattern
D=A // Remember the pattern
@19990 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@19991 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 26
@30464 // Select pixel pattern
D=A // Remember the pattern
@20022 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20023 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 27
@30464 // Select pixel pattern
D=A // Remember the pattern
@20054 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20055 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 28
@30464 // Select pixel pattern
D=A // Remember the pattern
@20086 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20087 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 29
@30464 // Select pixel pattern
D=A // Remember the pattern
@20118 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20119 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 30
@30464 // Select pixel pattern
D=A // Remember the pattern
@20150 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20151 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 31
@30464 // Select pixel pattern
D=A // Remember the pattern
@20182 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20183 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 32
@30464 // Select pixel pattern
D=A // Remember the pattern
@20214 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20215 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 33
@30464 // Select pixel pattern
D=A // Remember the pattern
@20246 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@20247 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 34
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20278 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@20279 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 35
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20310 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@20311 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 36
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20342 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@20343 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 37
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20374 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20375 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 38
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20406 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20407 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 39
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20438 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20439 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 40
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20470 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20471 // Select screen address
M=D // Paint the 16 pixels

// PILLAR 3
// Starting coordinates: x=128, y=184

// Pillar row 1
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22280 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22281 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 2
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22312 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22313 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 3
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22344 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22345 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 4
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22376 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22377 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 5
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22408 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@22409 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 6
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22440 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@22441 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 7
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22472 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@22473 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 8
@30464 // Select pixel pattern
D=A // Remember the pattern
@22504 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22505 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 9
@30464 // Select pixel pattern
D=A // Remember the pattern
@22536 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22537 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 10
@30464 // Select pixel pattern
D=A // Remember the pattern
@22568 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22569 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 11
@30464 // Select pixel pattern
D=A // Remember the pattern
@22600 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22601 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 12
@30464 // Select pixel pattern
D=A // Remember the pattern
@22632 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22633 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 13
@30464 // Select pixel pattern
D=A // Remember the pattern
@22664 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22665 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 14
@30464 // Select pixel pattern
D=A // Remember the pattern
@22696 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22697 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 15
@30464 // Select pixel pattern
D=A // Remember the pattern
@22728 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22729 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 16
@30464 // Select pixel pattern
D=A // Remember the pattern
@22760 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22761 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 17
@30464 // Select pixel pattern
D=A // Remember the pattern
@22792 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22793 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 18
@30464 // Select pixel pattern
D=A // Remember the pattern
@22824 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22825 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 19
@30464 // Select pixel pattern
D=A // Remember the pattern
@22856 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22857 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 20
@30464 // Select pixel pattern
D=A // Remember the pattern
@22888 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22889 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 21
@30464 // Select pixel pattern
D=A // Remember the pattern
@22920 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22921 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 22
@30464 // Select pixel pattern
D=A // Remember the pattern
@22952 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22953 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 23
@30464 // Select pixel pattern
D=A // Remember the pattern
@22984 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22985 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 24
@30464 // Select pixel pattern
D=A // Remember the pattern
@23016 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23017 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 25
@30464 // Select pixel pattern
D=A // Remember the pattern
@23048 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23049 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 26
@30464 // Select pixel pattern
D=A // Remember the pattern
@23080 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23081 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 27
@30464 // Select pixel pattern
D=A // Remember the pattern
@23112 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23113 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 28
@30464 // Select pixel pattern
D=A // Remember the pattern
@23144 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23145 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 29
@30464 // Select pixel pattern
D=A // Remember the pattern
@23176 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23177 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 30
@30464 // Select pixel pattern
D=A // Remember the pattern
@23208 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23209 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 31
@30464 // Select pixel pattern
D=A // Remember the pattern
@23240 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23241 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 32
@30464 // Select pixel pattern
D=A // Remember the pattern
@23272 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23273 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 33
@30464 // Select pixel pattern
D=A // Remember the pattern
@23304 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23305 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 34
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23336 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@23337 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 35
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23368 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@23369 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 36
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23400 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@23401 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 37
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23432 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23433 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 38
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23464 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23465 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 39
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23496 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23497 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 40
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23528 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23529 // Select screen address
M=D // Paint the 16 pixels

// PILLAR 4
// Starting coordinates: x=352, y=184

// Pillar row 1
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22294 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22295 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 2
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22326 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22327 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 3
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22358 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22359 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 4
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22390 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22391 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 5
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22422 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@22423 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 6
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22454 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@22455 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 7
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@22486 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@22487 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 8
@30464 // Select pixel pattern
D=A // Remember the pattern
@22518 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22519 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 9
@30464 // Select pixel pattern
D=A // Remember the pattern
@22550 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22551 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 10
@30464 // Select pixel pattern
D=A // Remember the pattern
@22582 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22583 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 11
@30464 // Select pixel pattern
D=A // Remember the pattern
@22614 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22615 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 12
@30464 // Select pixel pattern
D=A // Remember the pattern
@22646 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22647 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 13
@30464 // Select pixel pattern
D=A // Remember the pattern
@22678 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22679 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 14
@30464 // Select pixel pattern
D=A // Remember the pattern
@22710 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22711 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 15
@30464 // Select pixel pattern
D=A // Remember the pattern
@22742 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22743 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 16
@30464 // Select pixel pattern
D=A // Remember the pattern
@22774 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22775 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 17
@30464 // Select pixel pattern
D=A // Remember the pattern
@22806 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22807 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 18
@30464 // Select pixel pattern
D=A // Remember the pattern
@22838 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22839 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 19
@30464 // Select pixel pattern
D=A // Remember the pattern
@22870 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22871 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 20
@30464 // Select pixel pattern
D=A // Remember the pattern
@22902 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22903 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 21
@30464 // Select pixel pattern
D=A // Remember the pattern
@22934 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22935 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 22
@30464 // Select pixel pattern
D=A // Remember the pattern
@22966 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22967 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 23
@30464 // Select pixel pattern
D=A // Remember the pattern
@22998 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@22999 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 24
@30464 // Select pixel pattern
D=A // Remember the pattern
@23030 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23031 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 25
@30464 // Select pixel pattern
D=A // Remember the pattern
@23062 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23063 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 26
@30464 // Select pixel pattern
D=A // Remember the pattern
@23094 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23095 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 27
@30464 // Select pixel pattern
D=A // Remember the pattern
@23126 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23127 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 28
@30464 // Select pixel pattern
D=A // Remember the pattern
@23158 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23159 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 29
@30464 // Select pixel pattern
D=A // Remember the pattern
@23190 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23191 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 30
@30464 // Select pixel pattern
D=A // Remember the pattern
@23222 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23223 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 31
@30464 // Select pixel pattern
D=A // Remember the pattern
@23254 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23255 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 32
@30464 // Select pixel pattern
D=A // Remember the pattern
@23286 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23287 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 33
@30464 // Select pixel pattern
D=A // Remember the pattern
@23318 // Select screen address
M=D // Paint the 16 pixels

@247 // Select pixel pattern
D=A // Remember the pattern
@23319 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 34
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23350 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@23351 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 35
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23382 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@23383 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 36
@16 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23414 // Select screen address
M=D // Paint the 16 pixels

@4095 // Select pixel pattern
D=A // Remember the pattern
@23415 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 37
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23446 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23447 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 38
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23478 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23479 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 39
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23510 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23511 // Select screen address
M=D // Paint the 16 pixels

// Pillar row 40
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23542 // Select screen address
M=D // Paint the 16 pixels

@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@23543 // Select screen address
M=D // Paint the 16 pixels


// ==================================================
// SECTION 9 - EXIT DOORWAY
// ==================================================
// Create an opening in the right wall.
// Draw a decorative frame, arrow and EXIT label.

// ERASE A SECTION OF THE RIGHT WALL

@48             // Select number of rows to erase
D=A             // Remember the number
@counter        // Select counter variable
M=D             // Save the number of remaining rows

@19743          // Select doorway starting address
D=A             // Remember the address
@pointer        // Select our paintbrush
M=D             // Save starting position

(EXIT_OPENING)
@pointer        // Find our pointer
A=M             // Retrieve actual screen address
M=0             // Paint all 16 pixels white

@32             // Select distance to next row
D=A             // Remember the distance
@pointer
M=D+M           // Move down one row

@counter
M=M-1           // Reduce remaining rows
D=M             // Remember remaining rows
@EXIT_OPENING
D;JGT           // Repeat until opening is complete

// DRAW DOORWAY FRAME, ARROW AND EXIT LABEL

// Pixel pattern value: 35808
@29728 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19101 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 4030
@4030 // Select pixel pattern
D=A // Remember pattern
@19102 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 34848
@30688 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19133 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 520
@520 // Select pixel pattern
D=A // Remember pattern
@19134 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 20512
@20512 // Select pixel pattern
D=A // Remember pattern
@19165 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 520
@520 // Select pixel pattern
D=A // Remember pattern
@19166 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 8672
@8672 // Select pixel pattern
D=A // Remember pattern
@19197 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 520
@520 // Select pixel pattern
D=A // Remember pattern
@19198 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 20512
@20512 // Select pixel pattern
D=A // Remember pattern
@19229 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 520
@520 // Select pixel pattern
D=A // Remember pattern
@19230 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 34848
@30688 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19261 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 520
@520 // Select pixel pattern
D=A // Remember pattern
@19262 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 35808
@29728 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19293 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 574
@574 // Select pixel pattern
D=A // Remember pattern
@19294 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19486 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19487 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19518 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19519 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19550 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19551 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19582 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19583 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19613 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19614 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19645 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19646 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19677 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19678 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19709 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@19710 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19741 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19773 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19805 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19837 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19869 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19901 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19933 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@19965 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 128
@128 // Select pixel pattern
D=A // Remember pattern
@20286 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 256
@256 // Select pixel pattern
D=A // Remember pattern
@20318 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 512
@512 // Select pixel pattern
D=A // Remember pattern
@20350 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 1024
@1024 // Select pixel pattern
D=A // Remember pattern
@20382 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 2048
@2048 // Select pixel pattern
D=A // Remember pattern
@20414 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 4096
@4096 // Select pixel pattern
D=A // Remember pattern
@20446 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 61440
@4096 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20477 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember pattern
@20478 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 61440
@4096 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@20509 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 16383
@16383 // Select pixel pattern
D=A // Remember pattern
@20510 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 4096
@4096 // Select pixel pattern
D=A // Remember pattern
@20542 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 2048
@2048 // Select pixel pattern
D=A // Remember pattern
@20574 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 1024
@1024 // Select pixel pattern
D=A // Remember pattern
@20606 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 512
@512 // Select pixel pattern
D=A // Remember pattern
@20638 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 256
@256 // Select pixel pattern
D=A // Remember pattern
@20670 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 128
@128 // Select pixel pattern
D=A // Remember pattern
@20702 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21021 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21053 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21085 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21117 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21149 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21181 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21213 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 255
@255 // Select pixel pattern
D=A // Remember pattern
@21245 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21277 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21278 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21309 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21310 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21341 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21342 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65280
@256 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21373 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21374 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21406 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21407 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21438 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21439 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21470 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21471 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21502 // Select screen address
M=D|M // Add black pixels to existing graphics

// Pixel pattern value: 65535
@1 // Select pattern magnitude
D=-A // Remember signed pixel pattern
@21503 // Select screen address
M=D|M // Add black pixels to existing graphics


// ==================================================
// SECTION 10 - END
// ==================================================
//
// Room and character rendering are complete.
// Hack has no dedicated HALT instruction.
// This infinite loop keeps our scene on the screen.

(END)
@END            // Select the END label
0;JMP           // Jump back to END forever
