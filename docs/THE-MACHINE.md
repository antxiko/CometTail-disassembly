# How the machine plays

![the demo](imagenes/demostracion.gif)

*The demo: the machine steers both comets.*

Before each square, the machine's comet looks only at the **four squares around it** (`mira_alrededor`, 0xA8A4) and does this:

1. It heads for its food. First it finishes the direction it is going in and, once level with the food, turns towards it.
2. If the square it wants is taken, it tries the others in order.
3. If a tail is in the way, it checks **which way that piece was going**, and that decides which side it tries first. If it is a wall, it goes by which half of the screen it is in.
4. If none is free, it goes straight on and crashes.

It looks no further than that, so it boxes itself in.

## It never looks for the door

Nowhere in the program does the machine head for its door. And if, with one player, it went through by chance, the game treats it just like a crash: its tail burns away and you carry on.

## The demo

It picks one of the first five scenes at random. The wait between steps is less than half that of level 5.
