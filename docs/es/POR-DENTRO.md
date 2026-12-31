# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Programa en BASIC | 215 líneas, 6.019 bytes |
| Código máquina | 3.137 bytes |
| Todo lo demás, con el BASIC | 13.247 bytes |
| Instrucciones | 1.489 |
| Comentadas | 838, el 56,3 % |
| Rutinas y etiquetas | 142 |
| sha1 del volcado | `a054ddeaf471212764cc596bcbd30e94b10e6c28` |

El listado reensambla en **el mismo cartucho, byte a byte**. El programa en texto está en `src/comettail.bas`.

De los comentarios del código máquina, unos 500 están escritos a mano; el resto dicen qué variable o qué registro del sonido se toca, o qué rutina de la BIOS se llama. Las 215 líneas de BASIC van todas explicadas.

El BASIC lleva la portada, el menú, los premios y los letreros. Cada escena se juega entera en código máquina: hay una entrada para un jugador (`un_jugador`, 0xA0BD), otra para dos y otra para la demostración.

## La cola

El juego guarda la dirección de pantalla de cada trozo en una **cola circular** de 512 casillas para cada cometa. Para avanzar solo apunta la casilla nueva y borra la última. Para crecer, no borra.

Los choques los mira en la propia pantalla: si en la casilla nueva hay algo que no es comida, has chocado.

## Los dibujos

![los dibujos](../imagenes/dibujos.png)

*Arriba, los trozos de los dos cometas: son los mismos dibujos con otro color. En la última fila, los ocho dibujos de la cabeza, uno por cada punto que avanza.*

Los dos últimos bits de cada trozo recto dicen hacia dónde iba el cometa. La máquina los usa para esquivar.

Las letras de la portada también están hechas con trozos de cometa.

## Las escenas

Cada una es una lista de paredes de cuatro bytes: columna y fila de un extremo, y del otro. Una lista vacía es la escena 1. Todas, con su tabla, ocupan 4.070 bytes a partir de 0xB000.

## Dónde cae la comida

Se saca un número al azar para la columna y otro para la fila, y se repite hasta dar con una casilla vacía. El azar empieza en el reloj del ordenador al salir del menú: por eso cada partida es distinta.

## Qué se ha comprobado

- Las 50 escenas, dibujadas desde la ROM y pasadas con las teclas en nuestro emulador.
- Una escena con dos jugadores, los dos con el teclado.
- La contraseña, con la escena 46.
- No hemos probado los joysticks.
- No está probado en un MSX de verdad.
