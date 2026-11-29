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
// SECTION 6 - END
// ==================================================
//
// Room and character rendering are complete.
// Hack has no dedicated HALT instruction.
// This infinite loop keeps our scene on the screen.

(END)
@END            // Select the END label
0;JMP           // Jump back to END forever
