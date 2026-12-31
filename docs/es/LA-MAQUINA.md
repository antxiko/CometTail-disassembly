# Cómo juega la máquina

![la demostración](../imagenes/demostracion.gif)

*La demostración: la máquina lleva los dos cometas.*

Antes de cada casilla, el cometa de la máquina mira solo las **cuatro casillas de al lado** (`mira_alrededor`, 0xA8A4) y hace esto:

1. Va hacia su comida. Primero termina la dirección que lleva y, cuando llega a la altura de la comida, gira hacia ella.
2. Si la casilla que quiere está ocupada, prueba las otras en orden.
3. Si lo que estorba es una cola, mira **hacia dónde iba** ese trozo, y de eso depende por qué lado prueba antes. Si es una pared, lo decide según la mitad de la pantalla en la que está.
4. Si no hay ninguna libre, sigue recto y choca.

No mira más allá, así que se encierra solo.

## No busca la puerta

En ningún sitio del programa la máquina va a su puerta. Y si con un jugador pasara por ella de casualidad, el juego lo trata igual que un choque: su cola se consume y tú sigues.

## La demostración

Sale una de las cinco primeras escenas, al azar. La espera entre paso y paso es menos de la mitad que la del nivel 5.
