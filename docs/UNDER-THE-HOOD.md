# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| BASIC program | 215 lines, 6,019 bytes |
| Machine code | 3,137 bytes |
| Everything else, BASIC included | 13,247 bytes |
| Instructions | 1,489 |
| Commented | 838, 56.3% |
| Routines and labels | 142 |
| sha1 of the dump | `a054ddeaf471212764cc596bcbd30e94b10e6c28` |

The listing reassembles into **the same cartridge, byte for byte**. The program as text is in `src/comettail.bas`.

Of the machine code comments, about 500 were written by hand; the rest say which variable or sound register is touched, or which BIOS routine is called. All 215 lines of BASIC are explained. The comments are in Spanish.

BASIC handles the title screen, the menu, the bonuses and the signs. Each scene is played entirely in machine code: there is one entry for one player (`un_jugador`, 0xA0BD), another for two and another for the demo.

## The tail

The game keeps the screen address of every piece in a **circular queue** of 512 squares for each comet. To move on, it only notes the new square and erases the last one. To grow, it doesn't erase.

It checks for crashes on the screen itself: if there is anything but food in the new square, you have crashed.

## The drawings

![the drawings](imagenes/dibujos.png)

*At the top, the pieces of both comets: the same drawings in another colour. In the last row, the eight drawings of the head, one for each dot it moves.*

The last two bits of each straight piece say which way the comet was going. The machine uses them to dodge.

The letters on the title screen are also made of comet pieces.

## The scenes

Each is a list of four-byte walls: column and row of one end, and of the other. Scene 1 is an empty list. All of them, with their table, take 4,070 bytes from 0xB000.

## Where the food lands

One random number gives the column and another the row, and it repeats until it hits an empty square. The random numbers start from the computer's clock on leaving the menu: that is why every game is different.

## What we checked

- The 50 scenes, drawn from the ROM and cleared with the keys on our emulator.
- One scene with two players, both on the keyboard.
- The password, with scene 46.
- We haven't tried the joysticks.
- It has not been tried on a real MSX.
