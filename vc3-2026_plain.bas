' ****************************************************************************
' ****** Vintage Computing Christmas Challenge 2026 (VC³ 2026)
' ****************************************************************************
' *** Christmas Word Square 2026
' ****************************************************************************
' * Author: Marco Spedaletti
' * Category: Christmas Challenge 2026
' * Systems: ATARI 400/800, Commodore 64, Commodore 128, Tandy COCO 1/2/3,
' *          ColecoVision, Amstrad CPC 664, GameBoy,
' *          Thomson MO5, MSX, Olivetti Prodest PC128, Commodore VIC-20,
' *          ZX Spectrum 48K.
' * Language: ugBASIC 1.18.2
' * Len source code: 125 bytes
' ****************************************************************************
' * This algorithm leverages a specific characteristic of the pattern to be 
' * drawn: the text scrolls downward with a fixed offset. Consequently, there 
' * is no need to store every single line of the design; instead, each 
' * subsequent line can be derived from the preceding one. By repeating this 
' * process for every line—excluding the first and the last—we generate the 
' * design in the center of the screen. To improve the algorithm's spatial 
' * efficiency in terms of source code, the output is rendered using absolute 
' * screen positions. To optimize the executable, the source code was compiled 
' * with the option for implicit screen clearing (DEFINE CLS IMPLICIT), and 
' * the print routine was set as the default routine (DEFINE PRINT RAW).
' ****************************************************************************
' * The source is unique for all home computers and console, and it is written 
' * with ugBASIC, which is an isomorphic BASIC language with a cross compiler 
' * that allows you to directly generate executables for each of the supported 
' * home computers and consoles.
' ****************************************************************************

' First of all, we retrieve the number of columns that make up the computer 
' screen. We store this in a "throwaway" variable to save a few characters 
' when using it.
d = COLUMNS

' Now, let's set up another auxiliary variable, using the "+" symbol. It 
' will be used to implement the filler.
p = "+"

' Now, let’s calculate the starting position for drawing the square. This 
' is done by subtracting the number of rows occupied by the square (which 
' is 12 rows high) from the total number of rows on the screen. Dividing 
' this result by two gives us the central vertical position, including a 
' vertical offset. To this, we add half the number of screen columns, 
' from which we subtract half the width of the square to be drawn.
x = (ROWS-12)/2*d+d/2-6

' This is the string we will start with: it represents the first row to 
' be drawn, but also serves as storage space for all updates to that row 
' as we draw the rest of the square.
s = "+CHRISTMASC+"

' Now let's calculate the padding of "+" symbols, which we will use at 
' the beginning and end of the square.
u = DUP(p,12)

' We draw the filler in the initial position.
PRINT@x,u

' Until we reached the end of the square...
WHILE j < 12

	' Let’s move forward by a number of columns equal to the screen 
	' width. Conceptually, this means moving to the next row while 
	' maintaining the same horizontal position—effectively shifting 
	' to the next row of the square.
	ADD x, d
	
	' We draw the string on the square.
	PRINT@x,s
	
	' And here is the magic: we calculate the next line by 
	' extracting segments from the previous one at fixed positions. 
	' In fact, the contest pattern is "scrolling" in nature; since 
	' the text has a fixed length, the remainder of the string can 
	' be determined as a fixed offset relative to the previous 
	' pattern. For this reason, we reconstruct the next string 
	' to be drawn.
	s = p+MID(s,3,9)+MID(s,3,1)+p
	
	' Move to the next line.
	INC j
	
WEND

' We draw the filler in the final position.
PRINT@x,u