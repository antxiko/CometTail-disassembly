# The game

![the title screen](imagenes/portada.png)

You steer a comet that leaves a tail. Everything you eat makes it longer, and if you touch a wall or any tail, you crash. There are **50 scenes**, for one or two people.

![scene 4](imagenes/escena_4.gif)

*Scene 4. The yellow comet is steered by a program of ours, using the keys.*

## The door

The tail starts at 1 and grows by itself to 11. At **60 pieces** your door opens: yellow's is at the top and blue's at the bottom. Leaving through it takes you to the next scene. If the tail drops below 60 again, the door closes. The other comet's door is no good: that counts as a crash.

| You eat | Your tail | The other's |
|---|---|---|
| food of your colour | grows 6 | |
| food of the other colour | grows 3 | loses 6 |

Each piece of food is worth 10 points, whoever it belongs to. The scores run down the sides of the screen.

## The time

The red bar is what you have left to eat in: **60 squares** of travel. If it empties, you lose 6 pieces and it starts again. Running out of tail also loses.

## The other comet

With one player, the machine steers blue. If it crashes, its tail burns away and clears the screen.

![the bonus](imagenes/premio.png)

Leaving earns a bonus: 10 points per piece of food, times the scene number. With one player you also gain a life, up to nine. You start with two.

![the end](imagenes/game_over.png)

## Two players

![two players](imagenes/dos_jugadores.gif)

*Both comets, steered by our program with the keys. Here blue gets out.*

There are no lives: the game goes on as long as one of the two gets out, and ends when neither does. The bonus goes to the one who leaves.

## Controls and levels

![the menu](imagenes/menu.png)

If you start with the space bar, yellow uses the cursor keys and blue uses **W, A, S and D**. If you start with the button, each has a joystick.

| Level | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Squares per second, one player | 6.4 | 7.4 | 8.9 | 11 | 14.2 |
| Seconds to eat | 9.3 | 8.1 | 6.8 | 5.5 | 4.2 |

*Measured on our emulator, in the first scene.*
