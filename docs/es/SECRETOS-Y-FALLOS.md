# Secretos y fallos

## La contraseña

En el menú, aprieta **CTRL y P** a la vez. El juego pide una contraseña que no menciona ninguna pantalla de instrucciones:

![la contraseña](../imagenes/contrasena.png)

Es **ABETTER**. Después pregunta a qué escena quieres ir, de la 1 a la 50, y se empieza con el espacio o con el botón.

La contraseña está **a la vista**: es lo que escriben las paredes de la [escena 20](LAS-ESCENAS.html).

Se juega esa escena y nada más. Si sales por la puerta dice CONGRATULATION, y si no, SORRY. Luego vuelves a donde estabas.

![escena superada](../imagenes/contrasena_final.png)

Si la contraseña está mal, vuelve al menú sin decir nada.

## Los créditos que no salen

En 0xA000 (`creditos`) hay un texto que el juego no enseña nunca:

> COMET TAIL GAME FOR MSX HOME COMPUTER SYSTEM  
> Copyright (C) 1983 by ASCII Co.  
> Written by H.Nagahara  
> Music composed by M.Okuma & Y.Takano  
> Special thanks to Tentsu Consumer Product Inc.  

Es el único sitio del cartucho donde firman sus autores.

## Pasar las 50 es rendirse

Después de la escena 50 no hay felicitación. Salen GAME OVER y **GIVE UP**, que es «rendirse»:

![el final](../imagenes/final.png)

Y ahí hay una errata. En la línea 60040, detrás de OVER, el autor escribió una **b** donde tocaban las comillas de cierre. El BASIC imprime la b y el punto y coma. La b no se ve, porque en esta pantalla las minúsculas no tienen color, así que queda un hueco negro y un **;** suelto.

## Lo que dejó el autor

Detrás del programa han quedado las variables de la última vez que lo probó. Se paró en la portada, con la cuenta de espera en 14 y el primer trozo de la música ya sonando.
