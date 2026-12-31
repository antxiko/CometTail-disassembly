# Secrets and bugs

## The password

At the menu, press **CTRL and P** together. The game asks for a password that no instruction screen mentions:

![the password](imagenes/contrasena.png)

It is **ABETTER**. Then it asks which scene you want, from 1 to 50, and you start with the space bar or the button.

The password is **in plain sight**: it is what the walls of [scene 20](THE-SCENES.html) spell.

You play that scene and nothing else. If you leave through the door it says CONGRATULATION, and if not, SORRY. Then you go back to where you were.

![scene cleared](imagenes/contrasena_final.png)

If the password is wrong, it goes back to the menu without a word.

## The credits nobody sees

At 0xA000 (`creditos`) there is a text the game never shows:

> COMET TAIL GAME FOR MSX HOME COMPUTER SYSTEM  
> Copyright (C) 1983 by ASCII Co.  
> Written by H.Nagahara  
> Music composed by M.Okuma & Y.Takano  
> Special thanks to Tentsu Consumer Product Inc.  

It is the only place in the cartridge where its authors sign.

## Clearing all 50 is giving up

After scene 50 there are no congratulations. You get GAME OVER and **GIVE UP**:

![the ending](imagenes/final.png)

And there is a typo in it. In line 60040, after OVER, the author typed a **b** where the closing quote should be. BASIC prints the b and the semicolon. The b can't be seen, because lower-case letters have no colour on this screen, so what is left is a black gap and a stray **;**.

## What the author left behind

After the program are the variables from the last time they tried it. They stopped at the title screen, with the wait counter at 14 and the first piece of music already playing.
