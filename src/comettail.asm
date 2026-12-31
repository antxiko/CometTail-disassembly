; ==========================================================================
; Comet Tail - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0x97D0: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 0d0h,097h	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 215 lineas. En texto, src/comettail.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    la direccion de cada cifra de los puntos
;   A$   lo que se lee, una voz de la musica, el marco del menu o el letrero del premio
;   B    como acaba el cometa azul
;   B$   otra voz de la musica, o el hueco que borra el marco
;   C$   la tercera voz
;   D    una cifra de los puntos
;   D#   los puntos, en un numero
;   D$   una casilla de la portada, el reloj en hexadecimal o una voz de la musica
;   G    jugadores: 1, 2, o 3 si se ha pulsado CTRL+P
;   GL   cuanto cambia G; al empezar, la espera con dos jugadores
;   H    el byte alto del reloj
;   I    un contador
;   J    la columna de la portada
;   L    la escena, desde 0; en el menu, el nivel
;   LL   cuanto cambia L; al empezar, la espera con un jugador
;   PL   trozos de la musica que han sonado
;   S    las vidas; en el menu, con que se empieza: 0 teclado, 1 joystick
;   W    vueltas de espera
;   X    la columna, o lo que devuelve USR
;   Y    la fila, o como acaba el cometa amarillo
;   Z    solo sale en DEFINTA-Z

programa:

; ===== EL BUCLE PRINCIPAL =====
; Reserva la memoria desde E600 para las colas de los cometas y sus fichas. Todas las variables, enteras
l110:
	defw l110_fin,110		;8013   110
	defb 092h,01ch,0f4h,001h,02ch,00ch,0ffh,0e5h,03ah	;8017   CLEAR500,&HE5FF:
	defb 0ach,041h,0f2h,05ah	;8020   DEFINTA-Z
	defb 000h	;8024
l110_fin:
; La portada y la demostracion
l120:
	defw l120_fin,120		;8025   120
	defb 08dh,00dh,0b1h,084h	;8029   GOSUB10000
	defb 000h	;802d
l120_fin:
; Espera a que acabe la musica de la portada
l125:
	defw l125_fin,125		;802e   125
	defb 08bh,0c1h,028h,011h,029h,0dah	;8032   IFPLAY(0)THEN
	defb 00dh,02dh,080h	;8038   125
	defb 000h	;803b
l125_fin:
; El menu
l130:
	defw l130_fin,130		;803c   130
	defb 08dh,00dh,0d4h,08bh	;8040   GOSUB20000
	defb 000h	;8044
l130_fin:
; Uno o dos jugadores, o la entrada con contrasena
l140:
	defw l140_fin,140		;8045   140
	defb 095h,047h,08dh,00dh,098h,080h,02ch,00dh,0dbh,081h,02ch,00dh,0fch,082h	;8049   ONGGOSUB1000,2000,3000
	defb 000h	;8057
l140_fin:
; Cuanto espera antes de volver a la portada
l150:
	defw l150_fin,150		;8058   150
	defb 057h,0efh,01ch,0bch,002h	;805c   W=700
	defb 000h	;8061
l150_fin:
; Un boton: otra partida con el mismo nivel, sin pasar por el menu
l160:
	defw l160_fin,160		;8062   160
	defb 08bh,0ffh,0a3h,028h,011h,029h,0f7h,0ffh,0a3h,028h,012h,029h,0f7h,0ffh,0a3h,028h,013h,029h,0dah	;8066   IFSTRIG(0)ORSTRIG(1)ORSTRIG(2)THEN
	defb 00dh,044h,080h	;8079   140
	defb 000h	;807c
l160_fin:
; Una vuelta menos
l170:
	defw l170_fin,170		;807d   170
	defb 057h,0efh,057h,0f2h,012h,03ah	;8081   W=W-1:
	defb 08bh,057h,0eeh,011h,0dah	;8087   IFW>0THEN
	defb 00dh,061h,080h	;808c   160
	defb 000h	;808f
l170_fin:
; Se cansa de esperar: a la portada
l180:
	defw l180_fin,180		;8090   180
	defb 089h,00dh,024h,080h	;8094   GOTO120
	defb 000h	;8098
l180_fin:

; ===== LA PARTIDA DE UN JUGADOR =====

partida_de_uno:
; Rotulo del autor
l1000:
	defw l1000_fin,1000		;8099   1000
	defb 03ah,08fh,0e6h,04fh,06eh,065h,020h,070h,06ch,061h,079h,065h,072h	;809d   'One player
	defb 000h	;80aa
l1000_fin:
; Los puntos a cero
l1010:
	defw l1010_fin,1010		;80ab   1010
	defb 08dh,00dh,037h,090h	;80af   GOSUB30000
	defb 000h	;80b3
l1010_fin:
; La primera escena y dos vidas
l1020:
	defw l1020_fin,1020		;80b4   1020
	defb 04ch,0efh,011h,03ah	;80b8   L=0:
	defb 053h,0efh,013h	;80bc   S=2
	defb 000h	;80bf
l1020_fin:
; Se lo pasa al codigo maquina: la escena, en dos bytes, y las vidas
l1030:
	defw l1030_fin,1030		;80c0   1030
	defb 098h,00ch,00ch,0eeh,02ch,04ch,020h,0fbh,01ch,000h,001h,03ah	;80c4   POKE&HEE0C,L MOD256:
	defb 098h,00ch,00dh,0eeh,02ch,04ch,0fch,01ch,000h,001h,03ah	;80d0   POKE&HEE0D,L\256:
	defb 098h,00ch,011h,0eeh,02ch,053h	;80db   POKE&HEE11,S
	defb 000h	;80e1
l1030_fin:
; El numero de la escena
l1035:
	defw l1035_fin,1035		;80e2   1035
	defb 08dh,00dh,066h,093h	;80e6   GOSUB35000
	defb 000h	;80ea
l1035_fin:
; Juega la escena entera en codigo maquina
l1040:
	defw l1040_fin,1040		;80eb   1040
	defb 097h,0ddh,0efh,00ch,0bdh,0a0h,03ah	;80ef   DEFUSR=&HA0BD:
	defb 058h,0efh,0ddh,028h,011h,029h	;80f6   X=USR(0)
	defb 000h	;80fc
l1040_fin:
; Como ha acabado el cometa amarillo. B no se usa
l1050:
	defw l1050_fin,1050		;80fd   1050
	defb 059h,0efh,0ffh,097h,028h,00ch,026h,0eeh,029h,03ah	;8101   Y=PEEK(&HEE26):
	defb 042h,0efh,0ffh,097h,028h,00ch,048h,0eeh,029h	;810b   B=PEEK(&HEE48)
	defb 000h	;8114
l1050_fin:
; 3 es que ha salido por su puerta; si no, ha perdido
l1060:
	defw l1060_fin,1060		;8115   1060
	defb 08bh,059h,0f0h,0eeh,014h,0dah	;8119   IFY<>3THEN
	defb 00dh,0a4h,081h	;811f   1500
	defb 000h	;8122
l1060_fin:
; Rotulo del autor
l1070:
	defw l1070_fin,1070		;8123   1070
	defb 03ah,08fh,0e6h,073h,075h,063h,063h,065h,073h,073h	;8127   'success
	defb 000h	;8131
l1070_fin:
; La musica, el premio y los puntos
l1080:
	defw l1080_fin,1080		;8132   1080
	defb 08dh,00dh,0edh,093h,03ah	;8136   GOSUB40000:
	defb 08dh,00dh,08ah,090h,03ah	;813b   GOSUB31000:
	defb 08dh,00dh,07dh,094h	;8140   GOSUB45000
	defb 000h	;8144
l1080_fin:
; Espera a que acabe la musica
l1085:
	defw l1085_fin,1085		;8145   1085
	defb 08bh,0c1h,028h,011h,029h,0dah	;8149   IFPLAY(0)THEN
	defb 00dh,044h,081h	;814f   1085
	defb 000h	;8152
l1085_fin:
; Y un rato mas
l1086:
	defw l1086_fin,1086		;8153   1086
	defb 082h,049h,0efh,011h,0d9h,01ch,0d0h,007h,03ah	;8157   FORI=0TO2000:
	defb 083h	;8160   NEXT
	defb 000h	;8161
l1086_fin:
; La siguiente escena. Cuantas hay lo lee de la ROM; despues de la ultima, a la linea 60000
l1090:
	defw l1090_fin,1090		;8162   1090
	defb 04ch,0efh,04ch,0f1h,012h,03ah	;8166   L=L+1:
	defb 08bh,04ch,0eeh,0efh,0ffh,097h,028h,00ch,0feh,0afh,029h,0f1h,0ffh,097h,028h,00ch,0ffh,0afh,029h,0f3h,01ch,000h,001h,020h	;816c   IFL>=PEEK(&HAFFE)+PEEK(&HAFFF)*256 THEN
	defb 0dah	;8184
	defb 00dh,096h,096h	;8185   60000
	defb 000h	;8188
l1090_fin:
; Una vida mas, hasta nueve
l1100:
	defw l1100_fin,1100		;8189   1100
	defb 053h,0efh,053h,0f1h,012h,03ah	;818d   S=S+1:
	defb 08bh,053h,0eeh,01ah,0dah	;8193   IFS>9THEN
	defb 053h,0efh,01ah	;8198   S=9
	defb 000h	;819b
l1100_fin:
; A jugarla
l1110:
	defw l1110_fin,1110		;819c   1110
	defb 089h,00dh,0bfh,080h	;81a0   GOTO1030
	defb 000h	;81a4
l1110_fin:
; Rotulo del autor
l1500:
	defw l1500_fin,1500		;81a5   1500
	defb 03ah,08fh,0e6h,066h,061h,069h,06ch	;81a9   'fail
	defb 000h	;81b0
l1500_fin:
; Una vida menos; sin ninguna, el final
l1510:
	defw l1510_fin,1510		;81b1   1510
	defb 053h,0efh,053h,0f2h,012h,03ah	;81b5   S=S-1:
	defb 08bh,053h,0f0h,012h,0dah	;81bb   IFS<1THEN
	defb 00dh,075h,095h	;81c0   50000
	defb 000h	;81c3
l1510_fin:
; Un rato para ver el choque
l1520:
	defw l1520_fin,1520		;81c4   1520
	defb 082h,049h,0efh,011h,0d9h,01ch,0b8h,00bh,03ah	;81c8   FORI=0TO3000:
	defb 083h	;81d1   NEXT
	defb 000h	;81d2
l1520_fin:
; Otra vez la misma escena
l1530:
	defw l1530_fin,1530		;81d3   1530
	defb 089h,00dh,0bfh,080h	;81d7   GOTO1030
	defb 000h	;81db
l1530_fin:

; ===== LA PARTIDA DE DOS JUGADORES =====

partida_de_dos:
; Rotulo del autor
l2000:
	defw l2000_fin,2000		;81dc   2000
	defb 03ah,08fh,0e6h,023h,023h,054h,077h,06fh,020h,070h,06ch,061h,079h,065h,072h,073h,023h,023h	;81e0   '##Two players##
	defb 000h	;81f2
l2000_fin:
; Los puntos a cero
l2010:
	defw l2010_fin,2010		;81f3   2010
	defb 08dh,00dh,037h,090h	;81f7   GOSUB30000
	defb 000h	;81fb
l2010_fin:
; La primera escena. Con dos no hay vidas
l2020:
	defw l2020_fin,2020		;81fc   2020
	defb 04ch,0efh,011h	;8200   L=0
	defb 000h	;8203
l2020_fin:
; La escena, en dos bytes, para el codigo maquina
l2030:
	defw l2030_fin,2030		;8204   2030
	defb 098h,00ch,00ch,0eeh,02ch,04ch,020h,0fbh,01ch,000h,001h,03ah	;8208   POKE&HEE0C,L MOD256:
	defb 098h,00ch,00dh,0eeh,02ch,04ch,0fch,01ch,000h,001h	;8214   POKE&HEE0D,L\256
	defb 000h	;821e
l2030_fin:
; El numero de la escena
l2035:
	defw l2035_fin,2035		;821f   2035
	defb 08dh,00dh,066h,093h	;8223   GOSUB35000
	defb 000h	;8227
l2035_fin:
; Juega la escena entera en codigo maquina
l2040:
	defw l2040_fin,2040		;8228   2040
	defb 097h,0ddh,0efh,00ch,06eh,0a1h,03ah	;822c   DEFUSR=&HA16E:
	defb 058h,0efh,0ddh,028h,011h,029h	;8233   X=USR(0)
	defb 000h	;8239
l2040_fin:
; Como han acabado los dos
l2050:
	defw l2050_fin,2050		;823a   2050
	defb 059h,0efh,0ffh,097h,028h,00ch,026h,0eeh,029h,03ah	;823e   Y=PEEK(&HEE26):
	defb 042h,0efh,0ffh,097h,028h,00ch,04ah,0eeh,029h	;8248   B=PEEK(&HEE4A)
	defb 000h	;8251
l2050_fin:
; Si no ha salido ninguno, el final
l2060:
	defw l2060_fin,2060		;8252   2060
	defb 08bh,028h,059h,0f0h,0eeh,014h,029h,0f6h,028h,042h,0f0h,0eeh,014h,029h,0dah	;8256   IF(Y<>3)AND(B<>3)THEN
	defb 00dh,075h,095h	;8265   50000
	defb 000h	;8268
l2060_fin:
; La musica
l2065:
	defw l2065_fin,2065		;8269   2065
	defb 08dh,00dh,0edh,093h	;826d   GOSUB40000
	defb 000h	;8271
l2065_fin:
; Rotulo del autor
l2069:
	defw l2069_fin,2069		;8272   2069
	defb 03ah,08fh,0e6h,073h,075h,063h,063h,065h,073h,073h	;8276   'success
	defb 000h	;8280
l2069_fin:
; El premio, para el que ha salido
l2070:
	defw l2070_fin,2070		;8281   2070
	defb 08bh,059h,0efh,014h,0dah	;8285   IFY=3THEN
	defb 08dh,00dh,08ah,090h,020h	;828a   GOSUB31000 
	defb 03ah,0a1h,08dh,00dh,0f9h,091h	;828f   ELSEGOSUB32000
	defb 000h	;8295
l2070_fin:
; Los puntos de los dos
l2080:
	defw l2080_fin,2080		;8296   2080
	defb 08dh,00dh,07dh,094h,03ah	;829a   GOSUB45000:
	defb 08dh,00dh,0fbh,094h	;829f   GOSUB46000
	defb 000h	;82a3
l2080_fin:
; Espera a que acabe la musica
l2085:
	defw l2085_fin,2085		;82a4   2085
	defb 08bh,0c1h,028h,011h,029h,0dah	;82a8   IFPLAY(0)THEN
	defb 00dh,0a3h,082h	;82ae   2085
	defb 000h	;82b1
l2085_fin:
; Y un rato mas
l2086:
	defw l2086_fin,2086		;82b2   2086
	defb 082h,049h,0efh,011h,0d9h,01ch,0d0h,007h,03ah	;82b6   FORI=0TO2000:
	defb 083h	;82bf   NEXT
	defb 000h	;82c0
l2086_fin:
; La siguiente escena, o la linea 60000 despues de la ultima
l2090:
	defw l2090_fin,2090		;82c1   2090
	defb 04ch,0efh,04ch,0f1h,012h,03ah	;82c5   L=L+1:
	defb 08bh,04ch,0eeh,0efh,0ffh,097h,028h,00ch,0feh,0afh,029h,0f1h,0ffh,097h,028h,00ch,0ffh,0afh,029h,0f3h,01ch,000h,001h,020h	;82cb   IFL>=PEEK(&HAFFE)+PEEK(&HAFFF)*256 THEN
	defb 0dah	;82e3
	defb 00dh,096h,096h,03ah	;82e4   60000:
	defb 03ah,08fh,0e6h,067h,069h,076h,065h,020h,075h,070h	;82e8   'give up
	defb 000h	;82f2
l2090_fin:
; A jugarla
l2100:
	defw l2100_fin,2100		;82f3   2100
	defb 089h,020h,00dh,003h,082h	;82f7   GOTO 2030
	defb 000h	;82fc
l2100_fin:

; ===== LA ENTRADA CON CONTRASENA =====

elige_escena:
; Rotulo del autor. Aqui se llega con CTRL+P en el menu
l3000:
	defw l3000_fin,3000		;82fd   3000
	defb 03ah,08fh,0e6h,023h,023h,043h,06fh,06dh,06dh,061h,06eh,064h,023h,023h	;8301   '##Command##
	defb 000h	;830f
l3000_fin:
; Vacia el teclado y pide la contrasena
l3010:
	defw l3010_fin,3010		;8310   3010
	defb 0c5h,012h,03ah	;8314   SCREEN1:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8317   COLOR15,1,1:
	defb 09fh,03ah	;831f   CLS:
	defb 097h,0ddh,0efh,00ch,056h,001h,03ah	;8321   DEFUSR=&H156:
	defb 058h,0efh,0ddh,028h,011h,029h,03ah	;8328   X=USR(0):
	defb 0afh,020h,085h,020h,022h,050h,061h,073h,073h,020h,077h,06fh,072h,064h,020h,03ah,020h,022h,03bh,041h,024h	;832f   LINE INPUT "Pass word : ";A$
	defb 000h	;8344
l3010_fin:
; Si no es ABETTER, al menu
l3020:
	defw l3020_fin,3020		;8345   3020
	defb 08bh,020h,041h,024h,0f0h,0eeh,022h,041h,042h,045h,054h,054h,045h,052h,022h,020h,0dah	;8349   IF A$<>"ABETTER" THEN
	defb 020h,08eh,020h,00dh,024h,080h	;835a    RETURN 120
	defb 000h	;8360
l3020_fin:
; El numero de la escena, desde 1
l3030:
	defw l3030_fin,3030		;8361   3030
	defb 0afh,085h,022h,053h,063h,065h,061h,06eh,020h,04eh,06fh,02eh,03ah,020h,022h,03bh,041h,024h,03ah	;8365   LINEINPUT"Scean No.: ";A$:
	defb 04ch,0efh,0ffh,094h,028h,041h,024h,029h,03ah	;8378   L=VAL(A$):
	defb 04ch,0efh,04ch,0f2h,012h	;8381   L=L-1
	defb 000h	;8386
l3030_fin:
; Si no existe, lo vuelve a pedir
l3040:
	defw l3040_fin,3040		;8387   3040
	defb 08bh,020h,04ch,0f0h,011h,020h,0f7h,020h,04ch,0eeh,0efh,0ffh,097h,028h,00ch,0feh,0afh,029h,0f1h,0ffh,097h,028h,00ch,0ffh	;838b   IF L<0 OR L>=PEEK(&HAFFE)+PEEK(&HAFFF)*256 THEN
	defb 0afh,029h,0f3h,01ch,000h,001h,020h,0dah	;83a3
	defb 020h,00dh,060h,083h	;83ab    3030
	defb 000h	;83af
l3040_fin:
; Que se empiece con el espacio o con el boton
l3043:
	defw l3043_fin,3043		;83b0   3043
	defb 0d8h,015h,02ch,00fh,017h,03ah	;83b4   LOCATE4,23:
	defb 091h,022h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,020h,04bh,045h,059h,020h,04fh,052h,020h,042h,055h,054h,054h	;83ba   PRINT"PUSH SPACE KEY OR BUTTON";:
	defb 04fh,04eh,022h,03bh,03ah	;83d2
	defb 000h	;83d7
l3043_fin:
; El espacio: teclado
l3045:
	defw l3045_fin,3045		;83d8   3045
	defb 08bh,0ffh,0a3h,028h,011h,029h,0dah	;83dc   IFSTRIG(0)THEN
	defb 053h,0efh,011h,03ah	;83e3   S=0:
	defb 089h,00dh,008h,084h	;83e7   GOTO3049
	defb 000h	;83eb
l3045_fin:
; El boton: joystick
l3046:
	defw l3046_fin,3046		;83ec   3046
	defb 08bh,0ffh,0a3h,028h,012h,029h,0dah	;83f0   IFSTRIG(1)THEN
	defb 053h,0efh,012h,03ah	;83f7   S=1:
	defb 089h,00dh,008h,084h	;83fb   GOTO3049
	defb 000h	;83ff
l3046_fin:
; Ninguno: sigue esperando
l3047:
	defw l3047_fin,3047		;8400   3047
	defb 089h,00dh,0d7h,083h	;8404   GOTO3045
	defb 000h	;8408
l3047_fin:
; Con que se juega, y la escena
l3049:
	defw l3049_fin,3049		;8409   3049
	defb 098h,00ch,017h,0eeh,02ch,053h,03ah	;840d   POKE&HEE17,S:
	defb 098h,00ch,00ch,0eeh,02ch,04ch,020h,0fbh,01ch,000h,001h,03ah	;8414   POKE&HEE0C,L MOD256:
	defb 098h,00ch,00dh,0eeh,02ch,04ch,0fch,01ch,000h,001h	;8420   POKE&HEE0D,L\256
	defb 000h	;842a
l3049_fin:
; Los puntos a cero
l3050:
	defw l3050_fin,3050		;842b   3050
	defb 08dh,00dh,037h,090h	;842f   GOSUB30000
	defb 000h	;8433
l3050_fin:
; Un jugador, y cero vidas en el marcador
l3060:
	defw l3060_fin,3060		;8434   3060
	defb 098h,020h,00ch,00eh,0eeh,02ch,011h,03ah	;8438   POKE &HEE0E,0:
	defb 098h,020h,00ch,011h,0eeh,02ch,011h	;8440   POKE &HEE11,0
	defb 000h	;8447
l3060_fin:
; Juega la escena
l3070:
	defw l3070_fin,3070		;8448   3070
	defb 097h,0ddh,0efh,00ch,0bdh,0a0h,03ah	;844c   DEFUSR=&HA0BD:
	defb 058h,0efh,0ddh,028h,011h,029h	;8453   X=USR(0)
	defb 000h	;8459
l3070_fin:
; Si ha salido por la puerta, CONGRATULATION; si no, SORRY
l3080:
	defw l3080_fin,3080		;845a   3080
	defb 08bh,020h,0ffh,097h,028h,00ch,026h,0eeh,029h,0efh,014h,020h,0dah	;845e   IF PEEK(&HEE26)=3 THEN
	defb 020h,08dh,00dh,0edh,093h,03ah	;846b    GOSUB40000:
	defb 0d8h,020h,00fh,00dh,02ch,00fh,017h,03ah	;8471   LOCATE 13,23:
	defb 091h,020h,022h,043h,04fh,04eh,047h,052h,041h,054h,055h,04ch,041h,054h,049h,04fh,04eh,022h,03bh,020h	;8479   PRINT "CONGRATULATION"; 
	defb 03ah,0a1h,020h,0d8h,020h,00fh,00fh,02ch,00fh,017h,03ah	;848d   ELSE LOCATE 15,23:
	defb 091h,020h,022h,053h,04fh,052h,052h,059h,022h,03bh	;8498   PRINT "SORRY";
	defb 000h	;84a2
l3080_fin:
; Los puntos
l3100:
	defw l3100_fin,3100		;84a3   3100
	defb 08dh,00dh,07dh,094h	;84a7   GOSUB45000
	defb 000h	;84ab
l3100_fin:
; Se acabo: es una sola escena
l3110:
	defw l3110_fin,3110		;84ac   3110
	defb 08eh	;84b0   RETURN
	defb 000h	;84b1
l3110_fin:

; ===== LA PORTADA =====

portada:
; Rotulo del autor
l10000:
	defw l10000_fin,10000		;84b2   10000
	defb 03ah,08fh,0e6h,023h,023h,023h,020h,054h,069h,074h,06ch,065h,020h,026h,020h,044h,065h,06dh,06fh,020h,023h,023h,023h	;84b6   '### Title & Demo ###
	defb 000h	;84cd
l10000_fin:
; Pantalla de textos con 32 columnas
l10010:
	defw l10010_fin,10010		;84ce   10010
	defb 0c5h,012h,02ch,011h,02ch,011h,02ch,013h,02ch,011h,03ah	;84d2   SCREEN1,0,0,2,0:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,014h,03ah	;84dd   COLOR15,1,3:
	defb 0cch,0ebh,03ah	;84e5   KEYOFF:
	defb 0a0h,00fh,020h,03ah	;84e8   WIDTH32:
	defb 09fh	;84ec   CLS
	defb 000h	;84ed
l10010_fin:
; Los dibujos del juego: las letras de la portada son trozos de cometa
l10020:
	defw l10020_fin,10020		;84ee   10020
	defb 097h,0ddh,0efh,00ch,0b8h,0a9h,03ah	;84f2   DEFUSR=&HA9B8:
	defb 058h,0efh,0ddh,028h,011h,029h	;84f9   X=USR(0)
	defb 000h	;84ff
l10020_fin:
; Los datos de las letras
l10030:
	defw l10030_fin,10030		;8500   10030
	defb 08ch,00eh,0f8h,02ah	;8504   RESTORE11000
	defb 000h	;8508
l10030_fin:
; COMET, casilla a casilla, con trozos amarillos
l10040:
	defw l10040_fin,10040		;8509   10040
	defb 082h,059h,0efh,014h,0d9h,018h,03ah	;850d   FORY=3TO7:
	defb 082h,04ah,0efh,015h,0d9h,00fh,01ch,03ah	;8514   FORJ=4TO28:
	defb 087h,044h,024h,03ah	;851c   READD$:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,059h,0f3h,00fh,020h,0f1h,04ah,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h	;8520   VPOKE BASE(5)+Y*32+J,VAL("&H"+D$):
	defb 029h,03ah	;8538
	defb 083h,03ah	;853a   NEXT:
	defb 083h	;853c   NEXT
	defb 000h	;853d
l10040_fin:
; TAIL, con trozos azules
l10050:
	defw l10050_fin,10050		;853e   10050
	defb 082h,059h,0efh,00fh,00ah,0d9h,00fh,00eh,03ah	;8542   FORY=10TO14:
	defb 082h,04ah,0efh,018h,0d9h,00fh,019h,03ah	;854b   FORJ=7TO25:
	defb 087h,044h,024h,03ah	;8553   READD$:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,059h,0f3h,00fh,020h,0f1h,04ah,02ch,0ffh,094h,028h,022h,026h,048h,022h,0f1h,044h,024h	;8557   VPOKE BASE(5)+Y*32+J,VAL("&H"+D$):
	defb 029h,03ah	;856f
	defb 083h,03ah	;8571   NEXT:
	defb 083h	;8573   NEXT
	defb 000h	;8574
l10050_fin:
; El copyright. Los huecos entre palabras son el codigo 28, que mueve el cursor, porque el caracter del espacio lleva ahora un cero
l10060:
	defw l10060_fin,10060		;8575   10060
	defb 0d8h,019h,02ch,00fh,012h,03ah	;8579   LOCATE8,18:
	defb 091h,022h,043h,04fh,050h,059h,052h,049h,047h,048h,054h,022h,0f1h,0ffh,096h,028h,00fh,01ch,029h,0f1h,022h,031h,039h,038h	;857f   PRINT"COPYRIGHT"+CHR$(28)+"1983";:
	defb 033h,022h,03bh,03ah	;8597
	defb 0d8h,016h,02ch,00fh,014h,03ah	;859b   LOCATE5,20:
	defb 091h,020h,022h,042h,059h,022h,0f1h,0ffh,096h,028h,00fh,01ch,029h,0f1h,022h,041h,053h,043h,049h,049h,022h,0f1h,0ffh,096h	;85a1   PRINT "BY"+CHR$(28)+"ASCII"+CHR$(28)+"CORPORATION";
	defb 028h,00fh,01ch,029h,0f1h,022h,043h,04fh,052h,050h,04fh,052h,041h,054h,049h,04fh,04eh,022h,03bh	;85b9
	defb 000h	;85cc
l10060_fin:
; Las tres voces, a tiempo 150 y volumen 10, y el primer trozo de la musica
l10065:
	defw l10065_fin,10065		;85cd   10065
	defb 041h,024h,0efh,022h,054h,031h,035h,030h,056h,031h,030h,022h,03ah	;85d1   A$="T150V10":
	defb 0c1h,020h,041h,024h,02ch,041h,024h,02ch,041h,024h,03ah	;85de   PLAY A$,A$,A$:
	defb 08ch,00eh,098h,03ah,03ah	;85e9   RESTORE15000:
	defb 050h,04ch,0efh,011h,03ah	;85ee   PL=0:
	defb 08dh,00dh,04fh,097h	;85f3   GOSUB61000
	defb 000h	;85f7
l10065_fin:
; Vueltas que lleva
l10070:
	defw l10070_fin,10070		;85f8   10070
	defb 057h,0efh,011h	;85fc   W=0
	defb 000h	;85ff
l10070_fin:
; Un boton: a jugar
l10080:
	defw l10080_fin,10080		;8600   10080
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,013h,029h,020h	;8604   IF STRIG(0) OR STRIG(1) OR STRIG(2) THEN
	defb 0dah	;861c
	defb 020h,08eh	;861d    RETURN
	defb 000h	;861f
l10080_fin:
; Cada 80 vueltas da otro trozo de la musica, hasta 13
l10085:
	defw l10085_fin,10085		;8620   10085
	defb 057h,0efh,057h,0f1h,012h,03ah	;8624   W=W+1:
	defb 08bh,020h,028h,057h,020h,0fbh,00fh,050h,0efh,011h,029h,0f6h,028h,050h,04ch,0f0h,00fh,00dh,029h,0dah	;862a   IF (W MOD80=0)AND(PL<13)THEN
	defb 08dh,00dh,04fh,097h	;863e   GOSUB61000
	defb 000h	;8642
l10085_fin:
; Hasta 1040 vueltas
l10086:
	defw l10086_fin,10086		;8643   10086
	defb 08bh,057h,0f0h,01ch,010h,004h,020h,0dah	;8647   IFW<1040 THEN
	defb 020h,00dh,0ffh,085h	;864f    10080
	defb 000h	;8653
l10086_fin:
; Y hasta que calle la musica
l10090:
	defw l10090_fin,10090		;8654   10090
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;8658   IF PLAY(0) THEN
	defb 020h,00dh,0ffh,085h	;8660    10080
	defb 000h	;8664
l10090_fin:

; ===== LA DEMOSTRACION =====
; La pantalla del juego
l10100:
	defw l10100_fin,10100		;8665   10100
	defb 0c5h,012h,02ch,011h,02ch,011h,02ch,013h,02ch,011h,03ah	;8669   SCREEN1,0,0,2,0:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8674   COLOR15,1,1:
	defb 09fh	;867c   CLS
	defb 000h	;867d
l10100_fin:
; La espera, 0800h; una de las cinco primeras escenas, al azar, y dos marcadores
l10110:
	defw l10110_fin,10110		;867e   10110
	defb 098h,00ch,022h,0eeh,02ch,011h,03ah	;8682   POKE&HEE22,0:
	defb 098h,00ch,023h,0eeh,02ch,019h,03ah	;8689   POKE&HEE23,8:
	defb 098h,00ch,00ch,0eeh,02ch,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,016h,029h,03ah	;8690   POKE&HEE0C,INT(RND(1)*5):
	defb 098h,00ch,00dh,0eeh,02ch,011h,03ah	;86a1   POKE&HEE0D,0:
	defb 098h,00ch,00eh,0eeh,02ch,012h	;86a8   POKE&HEE0E,1
	defb 000h	;86ae
l10110_fin:
; Los puntos a cero
l10115:
	defw l10115_fin,10115		;86af   10115
	defb 08dh,00dh,037h,090h,03ah	;86b3   GOSUB30000:
	defb 03ah,08fh,0e6h,043h,04ch,045h,041h,052h,020h,053h,043h,04fh,052h,045h	;86b8   'CLEAR SCORE
	defb 000h	;86c6
l10115_fin:
; La maquina contra la maquina
l10120:
	defw l10120_fin,10120		;86c7   10120
	defb 097h,0ddh,0efh,00ch,053h,0a2h,03ah	;86cb   DEFUSR=&HA253:
	defb 058h,0efh,0ddh,028h,011h,029h,03ah	;86d2   X=USR(0):
	defb 059h,0efh,01ch,0f4h,001h	;86d9   Y=500
	defb 000h	;86de
l10120_fin:
; Un boton: a jugar
l10130:
	defw l10130_fin,10130		;86df   10130
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,0f7h,020h,0ffh,0a3h,028h,012h,029h,020h,0f7h,020h,0ffh,0a3h,028h,013h,029h,020h,0dah	;86e3   IF STRIG(0)OR STRIG(1) OR STRIG(2) THEN
	defb 020h,08eh	;86fb    RETURN
	defb 000h	;86fd
l10130_fin:
; Se queda un rato el final
l10140:
	defw l10140_fin,10140		;86fe   10140
	defb 059h,0efh,059h,0f2h,012h,03ah	;8702   Y=Y-1:
	defb 08bh,059h,0eeh,011h,0dah	;8708   IFY>0THEN
	defb 00dh,0deh,086h	;870d   10130
	defb 000h	;8710
l10140_fin:
; Otra vez la portada
l10150:
	defw l10150_fin,10150		;8711   10150
	defb 089h,00dh,0cdh,084h	;8715   GOTO10010
	defb 000h	;8719
l10150_fin:

; ===== LAS LETRAS DE LA PORTADA =====
; COMET: cinco filas de veinticinco casillas, en hexadecimal
l11000:
	defw l11000_fin,11000		;871a   11000
	defb 084h,020h,038h,041h,02ch,038h,033h,02ch,038h,033h,02ch,038h,042h,02ch,030h,02ch,038h,041h,02ch,038h,033h,02ch,038h,033h	;871e   DATA 8A,83,83,8B,0,8A,83,83,8B,0,85,86,85,86,0,85,81,81,81,0,81,81,86,81,81
	defb 02ch,038h,042h,02ch,030h,02ch,038h,035h,02ch,038h,036h,02ch,038h,035h,02ch,038h,036h,02ch,030h,02ch,038h,035h,02ch,038h	;8736
	defb 031h,02ch,038h,031h,02ch,038h,031h,02ch,030h,02ch,038h,031h,02ch,038h,031h,02ch,038h,036h,02ch,038h,031h,02ch,038h,031h	;874e
	defb 000h	;8766
l11000_fin:
; COMET: cinco filas de veinticinco casillas, en hexadecimal
l11010:
	defw l11010_fin,11010		;8767   11010
	defb 084h,020h,038h,032h,02ch,030h,02ch,030h,02ch,038h,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,030h,02ch,038h,030h,02ch	;876b   DATA 82,0,0,80,0,82,0,0,80,0,80,82,80,82,0,80,0,0,0,0,0,0,82,0,0
	defb 030h,02ch,038h,030h,02ch,038h,032h,02ch,038h,030h,02ch,038h,032h,02ch,030h,02ch,038h,030h,02ch,030h,02ch,030h,02ch,030h	;8783
	defb 02ch,030h,02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,030h	;879b
	defb 000h	;87a8
l11010_fin:
; COMET: cinco filas de veinticinco casillas, en hexadecimal
l11020:
	defw l11020_fin,11020		;87a9   11020
	defb 084h,020h,038h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,030h,02ch,038h,030h,02ch,030h	;87ad   DATA 82,0,0,0,0,82,0,0,80,0,80,89,88,82,0,85,81,81,0,0,0,0,82,0,0
	defb 02ch,038h,030h,02ch,038h,039h,02ch,038h,038h,02ch,038h,032h,02ch,030h,02ch,038h,035h,02ch,038h,031h,02ch,038h,031h,02ch	;87c5
	defb 030h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,030h	;87dd
	defb 000h	;87eb
l11020_fin:
; COMET: cinco filas de veinticinco casillas, en hexadecimal
l11030:
	defw l11030_fin,11030		;87ec   11030
	defb 084h,020h,038h,032h,02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,030h,02ch,038h,030h,02ch	;87f0   DATA 82,0,0,82,0,82,0,0,80,0,80,0,0,82,0,80,0,0,0,0,0,0,82,0,0
	defb 030h,02ch,038h,030h,02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,038h,030h,02ch,030h,02ch,030h,02ch,030h,02ch,030h	;8808
	defb 02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,030h	;8820
	defb 000h	;882b
l11030_fin:
; COMET: cinco filas de veinticinco casillas, en hexadecimal
l11040:
	defw l11040_fin,11040		;882c   11040
	defb 084h,020h,038h,039h,02ch,038h,031h,02ch,038h,031h,02ch,038h,038h,02ch,030h,02ch,038h,039h,02ch,038h,031h,02ch,038h,031h	;8830   DATA 89,81,81,88,0,89,81,81,88,0,80,0,0,82,0,84,83,83,83,0,0,0,82,0,0
	defb 02ch,038h,038h,02ch,030h,02ch,038h,030h,02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,038h,034h,02ch,038h,033h,02ch	;8848
	defb 038h,033h,02ch,038h,033h,02ch,030h,02ch,030h,02ch,030h,02ch,038h,032h,02ch,030h,02ch,030h	;8860
	defb 000h	;8872
l11040_fin:
; TAIL: cinco filas de diecinueve
l12000:
	defw l12000_fin,12000		;8873   12000
	defb 084h,020h,039h,031h,02ch,039h,031h,02ch,039h,036h,02ch,039h,031h,02ch,039h,031h,02ch,030h,02ch,039h,035h,02ch,039h,031h	;8877   DATA 91,91,96,91,91,0,95,91,91,96,0,91,91,91,0,92,0,0,0
	defb 02ch,039h,031h,02ch,039h,036h,02ch,030h,02ch,039h,031h,02ch,039h,031h,02ch,039h,031h,02ch,030h,02ch,039h,032h,02ch,030h	;888f
	defb 02ch,030h,02ch,030h	;88a7
	defb 000h	;88ab
l12000_fin:
; TAIL: cinco filas de diecinueve
l12010:
	defw l12010_fin,12010		;88ac   12010
	defb 084h,020h,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,039h,030h,02ch,030h,02ch,030h,02ch,039h,032h	;88b0   DATA 0,0,92,0,0,0,90,0,0,92,0,0,92,0,0,92,0,0,0
	defb 02ch,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,030h	;88c8
	defb 000h	;88dc
l12010_fin:
; TAIL: cinco filas de diecinueve
l12020:
	defw l12020_fin,12020		;88dd   12020
	defb 084h,020h,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,039h,030h,02ch,039h,031h,02ch,039h,031h,02ch	;88e1   DATA 0,0,92,0,0,0,90,91,91,92,0,0,92,0,0,92,0,0,0
	defb 039h,032h,02ch,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,030h	;88f9
	defb 000h	;890f
l12020_fin:
; TAIL: cinco filas de diecinueve
l12030:
	defw l12030_fin,12030		;8910   12030
	defb 084h,020h,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,039h,030h,02ch,030h,02ch,030h,02ch,039h,032h	;8914   DATA 0,0,92,0,0,0,90,0,0,92,0,0,92,0,0,92,0,0,0
	defb 02ch,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,030h	;892c
	defb 000h	;8940
l12030_fin:
; TAIL: cinco filas de diecinueve
l12040:
	defw l12040_fin,12040		;8941   12040
	defb 084h,020h,030h,02ch,030h,02ch,039h,032h,02ch,030h,02ch,030h,02ch,030h,02ch,039h,030h,02ch,030h,02ch,030h,02ch,039h,032h	;8945   DATA 0,0,92,0,0,0,90,0,0,92,0,91,91,91,0,99,91,91,91
	defb 02ch,030h,02ch,039h,031h,02ch,039h,031h,02ch,039h,031h,02ch,030h,02ch,039h,039h,02ch,039h,031h,02ch,039h,031h,02ch,039h	;895d
	defb 031h	;8975
	defb 000h	;8976
l12040_fin:

; ===== LA MUSICA DE LA PORTADA =====
; Rotulo del autor
l15000:
	defw l15000_fin,15000		;8977   15000
	defb 03ah,08fh,0e6h,054h,069h,074h,06ch,065h,020h,06dh,075h,073h,069h,063h,020h,064h,061h,074h,061h	;897b   'Title music data
	defb 000h	;898e
l15000_fin:
; Un trozo: lo que toca cada una de las tres voces
l15010:
	defw l15010_fin,15010		;898f   15010
	defb 084h,020h,04fh,035h,052h,046h,02bh,034h,047h,02bh,034h,052h,02ch,04fh,035h,052h,046h,046h,02bh,052h,02ch,04fh,034h,043h	;8993   DATA O5RF+4G+4R,O5RFF+R,O4CRRO1G
	defb 052h,052h,04fh,031h,047h	;89ab
	defb 000h	;89b0
l15010_fin:
; Un trozo: lo que toca cada una de las tres voces
l15020:
	defw l15020_fin,15020		;89b1   15020
	defb 084h,020h,052h,04fh,036h,045h,031h,036h,052h,031h,036h,045h,031h,036h,052h,031h,036h,045h,044h,031h,036h,052h,031h,036h	;89b5   DATA RO6E16R16E16R16ED16R16C8,RO4GRG,CF+O3GO4F+
	defb 043h,038h,02ch,052h,04fh,034h,047h,052h,047h,02ch,043h,046h,02bh,04fh,033h,047h,04fh,034h,046h,02bh	;89cd
	defb 000h	;89e1
l15020_fin:
; Un trozo: lo que toca cada una de las tres voces
l15030:
	defw l15030_fin,15030		;89e2   15030
	defb 084h,020h,043h,038h,02eh,052h,031h,036h,043h,031h,036h,052h,031h,036h,043h,031h,036h,052h,031h,036h,043h,04fh,035h,047h	;89e6   DATA C8.R16C16R16C16R16CO5G,RGRG,CF+O3GO4F+
	defb 02ch,052h,047h,052h,047h,02ch,043h,046h,02bh,04fh,033h,047h,04fh,034h,046h,02bh	;89fe
	defb 000h	;8a0e
l15030_fin:
; Un trozo: lo que toca cada una de las tres voces
l15040:
	defw l15040_fin,15040		;8a0f   15040
	defb 084h,020h,04fh,036h,043h,043h,031h,036h,052h,031h,036h,043h,031h,036h,052h,031h,036h,044h,031h,036h,052h,031h,036h,043h	;8a13   DATA O6CC16R16C16R16D16R16C16R16D16R16E8,RGRG,O3AO4F+O3BO4F+
	defb 031h,036h,052h,031h,036h,044h,031h,036h,052h,031h,036h,045h,038h,02ch,052h,047h,052h,047h,02ch,04fh,033h,041h,04fh,034h	;8a2b
	defb 046h,02bh,04fh,033h,042h,04fh,034h,046h,02bh	;8a43
	defb 000h	;8a4c
l15040_fin:
; Un trozo: lo que toca cada una de las tres voces
l15050:
	defw l15050_fin,15050		;8a4d   15050
	defb 084h,020h,045h,032h,052h,032h,02ch,052h,047h,052h,047h,02ch,043h,046h,02bh,04fh,033h,047h,04fh,034h,046h,02bh	;8a51   DATA E2R2,RGRG,CF+O3GO4F+
	defb 000h	;8a67
l15050_fin:
; Un trozo: lo que toca cada una de las tres voces
l15060:
	defw l15060_fin,15060		;8a68   15060
	defb 084h,020h,052h,045h,031h,036h,052h,031h,036h,045h,031h,036h,052h,031h,036h,045h,044h,031h,036h,052h,031h,036h,043h,038h	;8a6c   DATA RE16R16E16R16ED16R16C8,RGRG,CF+O3GO4F+
	defb 02ch,052h,047h,052h,047h,02ch,043h,046h,02bh,04fh,033h,047h,04fh,034h,046h,02bh	;8a84
	defb 000h	;8a94
l15060_fin:
; Un trozo: lo que toca cada una de las tres voces
l15070:
	defw l15070_fin,15070		;8a95   15070
	defb 084h,020h,043h,038h,02eh,052h,031h,036h,043h,031h,036h,052h,031h,036h,043h,031h,036h,052h,031h,036h,043h,04fh,035h,047h	;8a99   DATA C8.R16C16R16C16R16CO5G,RGRG,CF+O3GO4F+
	defb 02ch,052h,047h,052h,047h,02ch,043h,046h,02bh,04fh,033h,047h,04fh,034h,046h,02bh	;8ab1
	defb 000h	;8ac1
l15070_fin:
; Un trozo: lo que toca cada una de las tres voces
l15080:
	defw l15080_fin,15080		;8ac2   15080
	defb 084h,020h,04fh,036h,043h,043h,031h,036h,052h,031h,036h,043h,031h,036h,052h,031h,036h,044h,031h,036h,052h,031h,036h,043h	;8ac6   DATA O6CC16R16C16R16D16R16C16R16D16R16C8,RGRG,O3AO4F+O3BO4F+
	defb 031h,036h,052h,031h,036h,044h,031h,036h,052h,031h,036h,043h,038h,02ch,052h,047h,052h,047h,02ch,04fh,033h,041h,04fh,034h	;8ade
	defb 046h,02bh,04fh,033h,042h,04fh,034h,046h,02bh	;8af6
	defb 000h	;8aff
l15080_fin:
; Un trozo: lo que toca cada una de las tres voces
l15090:
	defw l15090_fin,15090		;8b00   15090
	defb 084h,020h,043h,032h,052h,038h,046h,034h,02eh,02ch,052h,047h,038h,052h,038h,047h,031h,036h,052h,031h,036h,04fh,036h,044h	;8b04   DATA C2R8F4.,RG8R8G16R16O6D4.,CFE8R4.
	defb 034h,02eh,02ch,043h,046h,045h,038h,052h,034h,02eh	;8b1c
	defb 000h	;8b26
l15090_fin:
; Un trozo: lo que toca cada una de las tres voces
l15100:
	defw l15100_fin,15100		;8b27   15100
	defb 084h,020h,045h,032h,052h,038h,047h,034h,02eh,02ch,043h,032h,052h,038h,045h,034h,02eh,02ch,043h,038h,04fh,033h,047h,038h	;8b2b   DATA E2R8G4.,C2R8E4.,C8O3G8A8B8O4C4R4
	defb 041h,038h,042h,038h,04fh,034h,043h,034h,052h,034h	;8b43
	defb 000h	;8b4d
l15100_fin:
; Un trozo: lo que toca cada una de las tres voces
l15110:
	defw l15110_fin,15110		;8b4e   15110
	defb 084h,020h,04fh,036h,045h,032h,052h,038h,044h,034h,02eh,02ch,04fh,036h,043h,032h,052h,038h,04fh,035h,042h,034h,02eh,02ch	;8b52   DATA O6E2R8D4.,O6C2R8O5B4.,O4C8O3G8A8B8O4C4R4
	defb 04fh,034h,043h,038h,04fh,033h,047h,038h,041h,038h,042h,038h,04fh,034h,043h,034h,052h,034h	;8b6a
	defb 000h	;8b7c
l15110_fin:
; Un trozo: lo que toca cada una de las tres voces
l15120:
	defw l15120_fin,15120		;8b7d   15120
	defb 084h,020h,045h,031h,02ch,043h,031h,02ch,04fh,034h,043h,038h,04fh,033h,047h,038h,041h,038h,042h,038h,04fh,034h,043h,038h	;8b81   DATA E1,C1,O4C8O3G8A8B8O4C8O3G8A8B8
	defb 04fh,033h,047h,038h,041h,038h,042h,038h	;8b99
	defb 000h	;8ba1
l15120_fin:
; Un trozo: lo que toca cada una de las tres voces
l15130:
	defw l15130_fin,15130		;8ba2   15130
	defb 084h,020h,052h,04fh,036h,047h,038h,052h,038h,04fh,037h,043h,038h,052h,038h,052h,034h,02ch,052h,034h,04fh,036h,046h,02bh	;8ba6   DATA RO6G8R8O7C8R8R4,R4O6F+8R8B8R8R4,O4C8R8R2O3C4
	defb 038h,052h,038h,042h,038h,052h,038h,052h,034h,02ch,04fh,034h,043h,038h,052h,038h,052h,032h,04fh,033h,043h,034h	;8bbe
	defb 000h	;8bd4
l15130_fin:

; ===== EL MENU =====

menu:
; Rotulo del autor
l20000:
	defw l20000_fin,20000		;8bd5   20000
	defb 03ah,08fh,0e6h,023h,023h,023h,020h,047h,061h,06dh,065h,020h,063h,06fh,06eh,064h,069h,074h,069h,06fh,06eh,020h,064h,065h	;8bd9   '### Game condition define ###
	defb 066h,069h,06eh,065h,020h,023h,023h,023h	;8bf1
	defb 000h	;8bf9
l20000_fin:
; Letras blancas sobre verde y borde rojo
l20010:
	defw l20010_fin,20010		;8bfa   20010
	defb 0c5h,012h,02ch,011h,02ch,011h,02ch,013h,02ch,011h,03ah	;8bfe   SCREEN1,0,0,2,0:
	defb 0bdh,00fh,00fh,02ch,00fh,00ch,02ch,019h,03ah	;8c09   COLOR15,12,8:
	defb 09fh	;8c12   CLS
	defb 000h	;8c13
l20010_fin:
; Vacia el teclado
l20015:
	defw l20015_fin,20015		;8c14   20015
	defb 097h,0ddh,0efh,00ch,056h,001h,03ah	;8c18   DEFUSR=&H156:
	defb 058h,0efh,0ddh,028h,011h,029h	;8c1f   X=USR(0)
	defb 000h	;8c25
l20015_fin:
; El titulo y la escala de los niveles
l20020:
	defw l20020_fin,20020		;8c26   20020
	defb 0d8h,00fh,00bh,02ch,014h,03ah	;8c2a   LOCATE11,3:
	defb 091h,022h,043h,04fh,04dh,045h,054h,020h,054h,041h,049h,04ch,022h,03bh,03ah	;8c30   PRINT"COMET TAIL";:
	defb 0d8h,00fh,013h,02ch,016h,03ah	;8c3f   LOCATE19,5:
	defb 091h,022h,04ch,045h,056h,045h,04ch,022h,03bh,03ah	;8c45   PRINT"LEVEL";:
	defb 0d8h,00fh,00fh,02ch,017h,03ah	;8c4f   LOCATE15,6:
	defb 091h,022h,06ch,06fh,077h,03ch,02dh,020h,020h,02dh,03eh,068h,069h,067h,068h,022h,03bh	;8c55   PRINT"low<-  ->high";
	defb 000h	;8c66
l20020_fin:
; Una fila de cinco circulos para un jugador y otra para dos
l20030:
	defw l20030_fin,20030		;8c67   20030
	defb 0d8h,020h,017h,02ch,019h,03ah	;8c6b   LOCATE 6,8:
	defb 091h,022h,031h,020h,050h,04ch,041h,059h,045h,052h,020h,020h,084h,020h,084h,020h,084h,020h,084h,020h,084h,022h,03bh,03ah	;8c71   PRINT"1 PLAYER  ○ ○ ○ ○ ○";:
	defb 0d8h,017h,02ch,00fh,00ah,03ah	;8c89   LOCATE6,10:
	defb 091h,022h,032h,020h,050h,04ch,041h,059h,045h,052h,053h,020h,084h,020h,084h,020h,084h,020h,084h,020h,084h,022h,03bh	;8c8f   PRINT"2 PLAYERS ○ ○ ○ ○ ○";
	defb 000h	;8ca6
l20030_fin:
; "Elige el juego con los cursores (o la palanca) y pulsa el espacio (o el boton)"
l20040:
	defw l20040_fin,20040		;8ca7   20040
	defb 0d8h,020h,018h,02ch,00fh,00dh,03ah	;8cab   LOCATE 7,13:
	defb 091h,022h,0b6h,0b0h,0bfh,0d9h,0b7h,0b0h,028h,0bdh,0c3h,0a8h,0afh,0b8h,029h,0e3h,0deh,0b9h,0deh,0b0h,0d1h,022h,03bh,03ah	;8cb2   PRINT"カーソルキー(スティック)て゛ケ゛ーム";:
	defb 0d8h,017h,02ch,00fh,00eh,03ah	;8cca   LOCATE6,14:
	defb 091h,022h,086h,094h,0f7h,0ebh,0deh,0a4h,020h,0bdh,0cdh,0dfh,0b0h,0bdh,0b7h,0b0h,028h,0ceh,0deh,0c0h,0ddh,029h,022h,03bh	;8cd0   PRINT"をえらひ゛、 スヘ゜ースキー(ホ゛タン)";
	defb 000h	;8ce8
l20040_fin:
; "Elige el juego con los cursores (o la palanca) y pulsa el espacio (o el boton)"
l20050:
	defw l20050_fin,20050		;8ce9   20050
	defb 0d8h,017h,02ch,00fh,00fh,03ah	;8ced   LOCATE6,15:
	defb 091h,022h,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03bh	;8cf3   PRINT"を おしてくた゛さい。";
	defb 000h	;8d02
l20050_fin:
; El copyright
l20052:
	defw l20052_fin,20052		;8d03   20052
	defb 0d8h,017h,02ch,00fh,012h,03ah	;8d07   LOCATE6,18:
	defb 091h,022h,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,028h,043h,029h,020h,031h,039h,038h,033h,022h,03bh,03ah	;8d0d   PRINT"Copyright (C) 1983";:
	defb 0d8h,00fh,00ah,02ch,00fh,013h,03ah	;8d24   LOCATE10,19:
	defb 091h,022h,062h,079h,020h,041h,053h,043h,049h,049h,020h,043h,06fh,02eh,022h,03bh	;8d2b   PRINT"by ASCII Co.";
	defb 000h	;8d3b
l20052_fin:
; El circulo elegido: un marco de tres por tres con un punto dentro. 31 baja una linea y 29 vuelve a la izquierda
l20060:
	defw l20060_fin,20060		;8d3c   20060
	defb 041h,024h,0efh,022h,001h,058h,001h,057h,001h,059h,022h,0f1h,0ffh,096h,028h,00fh,01fh,029h,0f1h,0e3h,028h,014h,02ch,00fh	;8d40   A$="┌─┐"+CHR$(31)+STRING$(3,29)+"│●│"+CHR$(31)+STRING$(3,29)+"└─┘"
	defb 01dh,029h,0f1h,022h,001h,056h,085h,001h,056h,022h,0f1h,0ffh,096h,028h,00fh,01fh,029h,0f1h,0e3h,028h,014h,02ch,00fh,01dh	;8d58
	defb 029h,0f1h,022h,001h,05ah,001h,057h,001h,05bh,022h	;8d70
	defb 000h	;8d7a
l20060_fin:
; El mismo circulo sin marco, para borrarlo
l20065:
	defw l20065_fin,20065		;8d7b   20065
	defb 042h,024h,0efh,022h,020h,020h,020h,022h,0f1h,0ffh,096h,028h,00fh,01fh,029h,0f1h,0e3h,028h,014h,02ch,00fh,01dh,029h,0f1h	;8d7f   B$="   "+CHR$(31)+STRING$(3,29)+" ○ "+CHR$(31)+STRING$(3,29)+"   "
	defb 022h,020h,084h,020h,022h,0f1h,0ffh,096h,028h,00fh,01fh,029h,0f1h,0e3h,028h,014h,02ch,00fh,01dh,029h,0f1h,022h,020h,020h	;8d97
	defb 020h,022h	;8daf
	defb 000h	;8db1
l20065_fin:
; El nivel 3 y un jugador
l20070:
	defw l20070_fin,20070		;8db2   20070
	defb 04ch,0efh,014h,03ah	;8db6   L=3:
	defb 047h,0efh,012h	;8dba   G=1
	defb 000h	;8dbd
l20070_fin:
; Dibuja el marco
l20080:
	defw l20080_fin,20080		;8dbe   20080
	defb 0d8h,04ch,0f3h,013h,0f1h,00fh,00dh,02ch,047h,0f3h,013h,0f1h,016h,03ah	;8dc2   LOCATEL*2+13,G*2+5:
	defb 091h,041h,024h,03bh	;8dd0   PRINTA$;
	defb 000h	;8dd4
l20080_fin:
; El espacio: se juega con el teclado
l20090:
	defw l20090_fin,20090		;8dd5   20090
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,0dah	;8dd9   IF STRIG(0)THEN
	defb 053h,0efh,011h,03ah	;8de1   S=0:
	defb 089h,00dh,064h,08fh	;8de5   GOTO21000
	defb 000h	;8de9
l20090_fin:
; El boton: con el joystick
l20100:
	defw l20100_fin,20100		;8dea   20100
	defb 08bh,020h,0ffh,0a3h,028h,012h,029h,0f7h,020h,0ffh,0a3h,028h,013h,029h,020h,0dah	;8dee   IF STRIG(1)OR STRIG(2) THEN
	defb 020h,053h,0efh,012h,03ah	;8dfe    S=1:
	defb 089h,00dh,064h,08fh	;8e03   GOTO21000
	defb 000h	;8e07
l20100_fin:
; CTRL+P: la entrada con contrasena
l20105:
	defw l20105_fin,20105		;8e08   20105
	defb 08bh,020h,0ech,0f0h,0eeh,0ffh,096h,028h,00fh,010h,029h,0dah	;8e0c   IF INKEY$<>CHR$(16)THEN
	defb 00dh,025h,08eh	;8e18   20110
	defb 03ah,0a1h,047h,0efh,014h,03ah	;8e1b   ELSEG=3:
	defb 089h,00dh,064h,08fh	;8e21   GOTO21000
	defb 000h	;8e25
l20105_fin:
; Arriba: un jugador
l20110:
	defw l20110_fin,20110		;8e26   20110
	defb 08bh,0ffh,0a2h,028h,011h,029h,0efh,012h,0f7h,0ffh,0a2h,028h,012h,029h,0efh,012h,0f7h,0ffh,0a2h,028h,013h,029h,0efh,012h	;8e2a   IFSTICK(0)=1ORSTICK(1)=1ORSTICK(2)=1THEN
	defb 0dah	;8e42
	defb 047h,04ch,0efh,0f2h,012h,03ah	;8e43   GL=-1:
	defb 089h,00dh,0cch,08eh	;8e49   GOTO20160
	defb 000h	;8e4d
l20110_fin:
; Derecha: un nivel mas
l20120:
	defw l20120_fin,20120		;8e4e   20120
	defb 08bh,0ffh,0a2h,028h,011h,029h,0efh,014h,0f7h,0ffh,0a2h,028h,012h,029h,0efh,014h,0f7h,0ffh,0a2h,028h,013h,029h,0efh,014h	;8e52   IFSTICK(0)=3ORSTICK(1)=3ORSTICK(2)=3THEN
	defb 0dah	;8e6a
	defb 04ch,04ch,0efh,012h,03ah	;8e6b   LL=1:
	defb 089h,00dh,0cch,08eh	;8e70   GOTO20160
	defb 000h	;8e74
l20120_fin:
; Abajo: dos jugadores
l20130:
	defw l20130_fin,20130		;8e75   20130
	defb 08bh,0ffh,0a2h,028h,011h,029h,0efh,016h,0f7h,0ffh,0a2h,028h,012h,029h,0efh,016h,0f7h,0ffh,0a2h,028h,013h,029h,0efh,016h	;8e79   IFSTICK(0)=5ORSTICK(1)=5ORSTICK(2)=5THEN
	defb 0dah	;8e91
	defb 047h,04ch,0efh,012h,03ah	;8e92   GL=1:
	defb 089h,00dh,0cch,08eh	;8e97   GOTO20160
	defb 000h	;8e9b
l20130_fin:
; Izquierda: un nivel menos
l20140:
	defw l20140_fin,20140		;8e9c   20140
	defb 08bh,0ffh,0a2h,028h,011h,029h,0efh,018h,0f7h,0ffh,0a2h,028h,012h,029h,0efh,018h,0f7h,0ffh,0a2h,028h,013h,029h,0efh,018h	;8ea0   IFSTICK(0)=7ORSTICK(1)=7ORSTICK(2)=7THEN
	defb 0dah	;8eb8
	defb 04ch,04ch,0efh,0f2h,012h,03ah	;8eb9   LL=-1:
	defb 089h,00dh,0cch,08eh	;8ebf   GOTO20160
	defb 000h	;8ec3
l20140_fin:
; Nada: sigue mirando
l20150:
	defw l20150_fin,20150		;8ec4   20150
	defb 089h,00dh,0d4h,08dh	;8ec8   GOTO20090
	defb 000h	;8ecc
l20150_fin:
; Una nota
l20160:
	defw l20160_fin,20160		;8ecd   20160
	defb 0c1h,020h,022h,056h,039h,054h,032h,030h,030h,043h,031h,036h,022h	;8ed1   PLAY "V9T200C16"
	defb 000h	;8ede
l20160_fin:
; Espera a que acabe
l20170:
	defw l20170_fin,20170		;8edf   20170
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;8ee3   IF PLAY(0) THEN
	defb 020h,00dh,0deh,08eh	;8eeb    20170
	defb 000h	;8eef
l20170_fin:
; Borra el marco
l20180:
	defw l20180_fin,20180		;8ef0   20180
	defb 0d8h,04ch,0f3h,013h,0f1h,00fh,00dh,02ch,047h,0f3h,013h,0f1h,016h,03ah	;8ef4   LOCATEL*2+13,G*2+5:
	defb 091h,042h,024h,03bh	;8f02   PRINTB$;
	defb 000h	;8f06
l20180_fin:
; Si se sale del menu, se queda donde estaba
l20190:
	defw l20190_fin,20190		;8f07   20190
	defb 08bh,028h,04ch,0f1h,04ch,04ch,029h,0f0h,012h,0f7h,028h,04ch,0f1h,04ch,04ch,029h,0eeh,016h,0f7h,028h,047h,0f1h,047h,04ch	;8f0b   IF(L+LL)<1OR(L+LL)>5OR(G+GL)<1OR(G+GL)>2THEN
	defb 029h,0f0h,012h,0f7h,028h,047h,0f1h,047h,04ch,029h,0eeh,013h,0dah	;8f23
	defb 047h,04ch,0efh,011h,03ah	;8f30   GL=0:
	defb 04ch,04ch,0efh,011h,03ah	;8f35   LL=0:
	defb 089h,00dh,0bdh,08dh	;8f3a   GOTO20080
	defb 000h	;8f3e
l20190_fin:
; El nivel y los jugadores nuevos
l20210:
	defw l20210_fin,20210		;8f3f   20210
	defb 04ch,0efh,04ch,0f1h,04ch,04ch,03ah	;8f43   L=L+LL:
	defb 047h,0efh,047h,0f1h,047h,04ch,03ah	;8f4a   G=G+GL:
	defb 04ch,04ch,0efh,011h,03ah	;8f51   LL=0:
	defb 047h,04ch,0efh,011h	;8f56   GL=0
	defb 000h	;8f5a
l20210_fin:
; A dibujar el marco
l20220:
	defw l20220_fin,20220		;8f5b   20220
	defb 089h,020h,00dh,0bdh,08dh	;8f5f   GOTO 20080
	defb 000h	;8f64
l20220_fin:

; ===== LO QUE SE HA ELEGIDO =====
; La espera: 3500h en el nivel 1 y 800h menos en cada uno. Con dos, 100h menos
l21000:
	defw l21000_fin,21000		;8f65   21000
	defb 04ch,04ch,0efh,00ch,000h,008h,0f3h,028h,014h,0f2h,04ch,029h,0f1h,00ch,000h,025h,03ah	;8f69   LL=&H800*(3-L)+&H2500:
	defb 047h,04ch,0efh,04ch,04ch,0f2h,00ch,000h,001h	;8f7a   GL=LL-&H100
	defb 000h	;8f83
l21000_fin:
; Las dos esperas y el mando, para el codigo maquina
l21010:
	defw l21010_fin,21010		;8f84   21010
	defb 098h,00ch,01eh,0eeh,02ch,04ch,04ch,020h,0fbh,01ch,000h,001h,03ah	;8f88   POKE&HEE1E,LL MOD256:
	defb 098h,00ch,01fh,0eeh,02ch,04ch,04ch,0fch,01ch,000h,001h,03ah	;8f95   POKE&HEE1F,LL\256:
	defb 098h,00ch,020h,0eeh,02ch,047h,04ch,020h,0fbh,01ch,000h,001h,03ah	;8fa1   POKE&HEE20,GL MOD256:
	defb 098h,00ch,021h,0eeh,02ch,047h,04ch,0fch,01ch,000h,001h,03ah	;8fae   POKE&HEE21,GL\256:
	defb 098h,020h,00ch,017h,0eeh,02ch,053h	;8fba   POKE &HEE17,S
	defb 000h	;8fc1
l21010_fin:
; Uno o dos marcadores
l21020:
	defw l21020_fin,21020		;8fc2   21020
	defb 08bh,020h,047h,0efh,012h,020h,0dah	;8fc6   IF G=1 THEN
	defb 020h,098h,00ch,00eh,0eeh,02ch,011h,020h	;8fcd    POKE&HEE0E,0 
	defb 03ah,0a1h,020h,098h,00ch,00eh,0eeh,02ch,012h	;8fd5   ELSE POKE&HEE0E,1
	defb 000h	;8fde
l21020_fin:
; El azar sale del reloj: los dos bytes de TIME, pasando por el texto en hexadecimal
l21030:
	defw l21030_fin,21030		;8fdf   21030
	defb 044h,024h,0efh,0ffh,082h,028h,022h,030h,030h,030h,022h,0f1h,0ffh,09bh,028h,0cbh,029h,02ch,015h,029h,03ah	;8fe3   D$=RIGHT$("000"+HEX$(TIME),4):
	defb 04ch,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,082h,028h,044h,024h,02ch,013h,029h,029h,03ah	;8ff8   L=VAL("&H"+RIGHT$(D$,2)):
	defb 048h,0efh,0ffh,094h,028h,022h,026h,048h,022h,0f1h,0ffh,081h,028h,044h,024h,02ch,013h,029h,029h	;900c   H=VAL("&H"+LEFT$(D$,2))
	defb 000h	;901f
l21030_fin:
; Lo guarda
l21040:
	defw l21040_fin,21040		;9020   21040
	defb 098h,00ch,00fh,0eeh,02ch,04ch,03ah	;9024   POKE&HEE0F,L:
	defb 098h,00ch,010h,0eeh,02ch,048h	;902b   POKE&HEE10,H
	defb 000h	;9031
l21040_fin:
; Vuelve
l21050:
	defw l21050_fin,21050		;9032   21050
	defb 08eh	;9036   RETURN
	defb 000h	;9037
l21050_fin:

; ===== LOS PUNTOS =====

borra_puntos:
; Rotulo del autor
l30000:
	defw l30000_fin,30000		;9038   30000
	defb 03ah,08fh,0e6h,023h,023h,023h,020h,043h,04ch,045h,041h,052h,020h,053h,043h,04fh,052h,045h,020h,023h,023h,023h	;903c   '### CLEAR SCORE ###
	defb 000h	;9052
l30000_fin:
; La pantalla del juego, vacia
l30005:
	defw l30005_fin,30005		;9053   30005
	defb 0c5h,012h,03ah	;9057   SCREEN1:
	defb 0a0h,00fh,020h,03ah	;905a   WIDTH32:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;905e   COLOR15,1,1:
	defb 0cch,0ebh,03ah	;9066   KEYOFF:
	defb 09fh	;9069   CLS
	defb 000h	;906a
l30005_fin:
; Las doce cifras a cero, seis de cada uno
l30010:
	defw l30010_fin,30010		;906b   30010
	defb 082h,020h,04ch,0efh,00ch,000h,0eeh,020h,0d9h,020h,00ch,00bh,0eeh,03ah	;906f   FOR L=&HEE00 TO &HEE0B:
	defb 098h,020h,04ch,02ch,011h,03ah	;907d   POKE L,0:
	defb 083h	;9083   NEXT
	defb 000h	;9084
l30010_fin:
; Vuelve
l30020:
	defw l30020_fin,30020		;9085   30020
	defb 08eh	;9089   RETURN
	defb 000h	;908a
l30020_fin:

premio_amarillo:
; Rotulo del autor
l31000:
	defw l31000_fin,31000		;908b   31000
	defb 03ah,08fh,0e6h,023h,023h,059h,065h,06ch,06ch,06fh,077h,020h,062h,06fh,06eh,061h,073h,023h,023h	;908f   '##Yellow bonas##
	defb 000h	;90a2
l31000_fin:
; Vacia el teclado
l31010:
	defw l31010_fin,31010		;90a3   31010
	defb 097h,0ddh,0efh,00ch,056h,001h,03ah	;90a7   DEFUSR=&H156:
	defb 058h,0efh,0ddh,028h,011h,029h	;90ae   X=USR(0)
	defb 000h	;90b4
l31010_fin:
; Junta las seis cifras en un numero
l31020:
	defw l31020_fin,31020		;90b5   31020
	defb 044h,023h,0efh,011h,03ah	;90b9   D#=0:
	defb 082h,041h,0efh,00ch,000h,0eeh,0d9h,00ch,005h,0eeh,03ah	;90be   FORA=&HEE00TO&HEE05:
	defb 044h,023h,0efh,044h,023h,0f3h,00fh,00ah,0f1h,0ffh,097h,028h,041h,029h,03ah	;90c9   D#=D#*10+PEEK(A):
	defb 083h	;90d8   NEXT
	defb 000h	;90d9
l31020_fin:
; Una fila de comida amarilla
l31030:
	defw l31030_fin,31030		;90da   31030
	defb 082h,058h,0efh,01ah,0d9h,00fh,016h,03ah	;90de   FORX=9TO22:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,01ch,000h,001h,0f1h,058h,02ch,00ch,08ch,000h,03ah	;90e6   VPOKE BASE(5)+256+X,&H8C:
	defb 083h	;90f7   NEXT
	defb 000h	;90f8
l31030_fin:
; El premio: diez puntos por cada comida y por el numero de la escena, con cinco cifras
l31040:
	defw l31040_fin,31040		;90f9   31040
	defb 041h,024h,0efh,0ffh,096h,028h,00ch,08ch,000h,029h,0f1h,0ffh,096h,028h,011h,029h,0f1h,022h,042h,04fh,04eh,055h,053h,022h	;90fd   A$=CHR$(&H8C)+CHR$(0)+"BONUS"+RIGHT$(STRING$(5,0)+MID$(STR$(PEEK(&HEE33)*(L+1)*10),2),5)+CHR$(0)+CHR$(&H8C)
	defb 0f1h,0ffh,082h,028h,0e3h,028h,016h,02ch,011h,029h,0f1h,0ffh,083h,028h,0ffh,093h,028h,0ffh,097h,028h,00ch,033h,0eeh,029h	;9115
	defb 0f3h,028h,04ch,0f1h,012h,029h,0f3h,00fh,00ah,029h,02ch,013h,029h,02ch,016h,029h,0f1h,0ffh,096h,028h,011h,029h,0f1h,0ffh	;912d
	defb 096h,028h,00ch,08ch,000h,029h	;9145
	defb 000h	;914b
l31040_fin:
; El letrero, letra a letra
l31050:
	defw l31050_fin,31050		;914c   31050
	defb 082h,058h,0efh,01ah,0d9h,00fh,016h,03ah	;9150   FORX=9TO22:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,01ch,020h,001h,0f1h,058h,02ch,0ffh,095h,028h,0ffh,083h,028h,041h,024h,02ch,058h,0f2h	;9158   VPOKE BASE(5)+288+X,ASC(MID$(A$,X-8,1)):
	defb 019h,02ch,012h,029h,029h,03ah	;9170
	defb 083h	;9176   NEXT
	defb 000h	;9177
l31050_fin:
; Otra fila de comida
l31060:
	defw l31060_fin,31060		;9178   31060
	defb 082h,058h,0efh,01ah,0d9h,00fh,016h,03ah	;917c   FORX=9TO22:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,01ch,040h,001h,0f1h,058h,02ch,00ch,08ch,000h,03ah	;9184   VPOKE BASE(5)+320+X,&H8C:
	defb 083h	;9195   NEXT
	defb 000h	;9196
l31060_fin:
; Suma el premio
l31070:
	defw l31070_fin,31070		;9197   31070
	defb 044h,023h,0efh,044h,023h,0f1h,0ffh,097h,028h,00ch,033h,0eeh,029h,0f3h,00fh,00ah,0f3h,028h,04ch,0f1h,012h,029h	;919b   D#=D#+PEEK(&HEE33)*10*(L+1)
	defb 000h	;91b1
l31070_fin:
; De la ultima cifra a la primera
l31080:
	defw l31080_fin,31080		;91b2   31080
	defb 082h,041h,0efh,00ch,005h,0eeh,0d9h,00ch,000h,0eeh,0dch,0f2h,012h	;91b6   FORA=&HEE05TO&HEE00STEP-1
	defb 000h	;91c3
l31080_fin:
; Separa la cifra y la guarda
l31090:
	defw l31090_fin,31090		;91c4   31090
	defb 044h,0efh,0ffh,094h,028h,0ffh,082h,028h,0ffh,093h,028h,044h,023h,029h,02ch,012h,029h,029h,03ah	;91c8   D=VAL(RIGHT$(STR$(D#),1)):
	defb 044h,023h,0efh,0ffh,0a1h,028h,044h,023h,0f4h,00fh,00ah,029h,03ah	;91db   D#=FIX(D#/10):
	defb 098h,020h,041h,02ch,044h	;91e8   POKE A,D
	defb 000h	;91ed
l31090_fin:
; La siguiente
l31100:
	defw l31100_fin,31100		;91ee   31100
	defb 083h	;91f2   NEXT
	defb 000h	;91f3
l31100_fin:
; Vuelve
l31200:
	defw l31200_fin,31200		;91f4   31200
	defb 08eh	;91f8   RETURN
	defb 000h	;91f9
l31200_fin:

premio_azul:
; Rotulo del autor
l32000:
	defw l32000_fin,32000		;91fa   32000
	defb 03ah,08fh,0e6h,023h,023h,042h,06ch,075h,065h,020h,062h,06fh,06eh,061h,073h,023h,023h	;91fe   '##Blue bonas##
	defb 000h	;920f
l32000_fin:
; Vacia el teclado
l32010:
	defw l32010_fin,32010		;9210   32010
	defb 097h,0ddh,0efh,00ch,056h,001h,03ah	;9214   DEFUSR=&H156:
	defb 058h,0efh,0ddh,028h,011h,029h	;921b   X=USR(0)
	defb 000h	;9221
l32010_fin:
; Junta las seis cifras del azul
l32020:
	defw l32020_fin,32020		;9222   32020
	defb 044h,023h,0efh,011h,03ah	;9226   D#=0:
	defb 082h,041h,0efh,00ch,006h,0eeh,0d9h,00ch,00bh,0eeh,03ah	;922b   FORA=&HEE06TO&HEE0B:
	defb 044h,023h,0efh,044h,023h,0f3h,00fh,00ah,0f1h,0ffh,097h,028h,041h,029h,03ah	;9236   D#=D#*10+PEEK(A):
	defb 083h	;9245   NEXT
	defb 000h	;9246
l32020_fin:
; Una fila de comida azul
l32030:
	defw l32030_fin,32030		;9247   32030
	defb 082h,058h,0efh,01ah,0d9h,00fh,016h,03ah	;924b   FORX=9TO22:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,01ch,000h,001h,0f1h,058h,02ch,00ch,09ch,000h,03ah	;9253   VPOKE BASE(5)+256+X,&H9C:
	defb 083h	;9264   NEXT
	defb 000h	;9265
l32030_fin:
; El mismo premio, con lo que ha comido el azul
l32040:
	defw l32040_fin,32040		;9266   32040
	defb 041h,024h,0efh,0ffh,096h,028h,00ch,09ch,000h,029h,0f1h,0ffh,096h,028h,011h,029h,0f1h,022h,042h,04fh,04eh,055h,053h,022h	;926a   A$=CHR$(&H9C)+CHR$(0)+"BONUS"+RIGHT$(STRING$(5,0)+MID$(STR$(PEEK(&HEE57)*(L+1)*10),2),5)+CHR$(0)+CHR$(&H9C)
	defb 0f1h,0ffh,082h,028h,0e3h,028h,016h,02ch,011h,029h,0f1h,0ffh,083h,028h,0ffh,093h,028h,0ffh,097h,028h,00ch,057h,0eeh,029h	;9282
	defb 0f3h,028h,04ch,0f1h,012h,029h,0f3h,00fh,00ah,029h,02ch,013h,029h,02ch,016h,029h,0f1h,0ffh,096h,028h,011h,029h,0f1h,0ffh	;929a
	defb 096h,028h,00ch,09ch,000h,029h	;92b2
	defb 000h	;92b8
l32040_fin:
; El letrero, letra a letra
l32050:
	defw l32050_fin,32050		;92b9   32050
	defb 082h,058h,0efh,01ah,0d9h,00fh,016h,03ah	;92bd   FORX=9TO22:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,01ch,020h,001h,0f1h,058h,02ch,0ffh,095h,028h,0ffh,083h,028h,041h,024h,02ch,058h,0f2h	;92c5   VPOKE BASE(5)+288+X,ASC(MID$(A$,X-8,1)):
	defb 019h,02ch,012h,029h,029h,03ah	;92dd
	defb 083h	;92e3   NEXT
	defb 000h	;92e4
l32050_fin:
; Otra fila de comida
l32060:
	defw l32060_fin,32060		;92e5   32060
	defb 082h,058h,0efh,01ah,0d9h,00fh,016h,03ah	;92e9   FORX=9TO22:
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,01ch,040h,001h,0f1h,058h,02ch,00ch,09ch,000h,03ah	;92f1   VPOKE BASE(5)+320+X,&H9C:
	defb 083h	;9302   NEXT
	defb 000h	;9303
l32060_fin:
; Suma el premio
l32070:
	defw l32070_fin,32070		;9304   32070
	defb 044h,023h,0efh,044h,023h,0f1h,0ffh,097h,028h,00ch,057h,0eeh,029h,0f3h,00fh,00ah,0f3h,028h,04ch,0f1h,012h,029h	;9308   D#=D#+PEEK(&HEE57)*10*(L+1)
	defb 000h	;931e
l32070_fin:
; De la ultima cifra a la primera
l32080:
	defw l32080_fin,32080		;931f   32080
	defb 082h,041h,0efh,00ch,00bh,0eeh,0d9h,00ch,006h,0eeh,0dch,0f2h,012h	;9323   FORA=&HEE0BTO&HEE06STEP-1
	defb 000h	;9330
l32080_fin:
; Separa la cifra y la guarda
l32090:
	defw l32090_fin,32090		;9331   32090
	defb 044h,0efh,0ffh,094h,028h,0ffh,082h,028h,0ffh,093h,028h,044h,023h,029h,02ch,012h,029h,029h,03ah	;9335   D=VAL(RIGHT$(STR$(D#),1)):
	defb 044h,023h,0efh,0ffh,0a1h,028h,044h,023h,0f4h,00fh,00ah,029h,03ah	;9348   D#=FIX(D#/10):
	defb 098h,020h,041h,02ch,044h	;9355   POKE A,D
	defb 000h	;935a
l32090_fin:
; La siguiente
l32100:
	defw l32100_fin,32100		;935b   32100
	defb 083h	;935f   NEXT
	defb 000h	;9360
l32100_fin:
; Vuelve
l32110:
	defw l32110_fin,32110		;9361   32110
	defb 08eh	;9365   RETURN
	defb 000h	;9366
l32110_fin:

anuncia_escena:
; Rotulo del autor
l35000:
	defw l35000_fin,35000		;9367   35000
	defb 03ah,08fh,0e6h,023h,023h,023h,020h,044h,049h,053h,050h,020h,053h,043h,045h,04eh,020h,04eh,04fh,020h,023h,023h,023h	;936b   '### DISP SCEN NO ###
	defb 000h	;9382
l35000_fin:
; La pantalla del juego, vacia
l35010:
	defw l35010_fin,35010		;9383   35010
	defb 0c5h,012h,03ah	;9387   SCREEN1:
	defb 0a0h,00fh,020h,03ah	;938a   WIDTH32:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;938e   COLOR15,1,1:
	defb 0cch,0ebh,03ah	;9396   KEYOFF:
	defb 09fh	;9399   CLS
	defb 000h	;939a
l35010_fin:
; SCENE, el numero y READY
l35020:
	defw l35020_fin,35020		;939b   35020
	defb 0d8h,01ah,02ch,00fh,00ch,03ah	;939f   LOCATE9,12:
	defb 091h,022h,053h,043h,045h,04eh,045h,022h,03bh,03ah	;93a5   PRINT"SCENE";:
	defb 0d8h,00fh,00eh,02ch,00fh,00ch,03ah	;93af   LOCATE14,12:
	defb 091h,0e4h,022h,023h,023h,023h,022h,03bh,04ch,0f1h,012h,03bh,03ah	;93b6   PRINTUSING"###";L+1;:
	defb 0d8h,00fh,012h,02ch,00fh,00ch,03ah	;93c3   LOCATE18,12:
	defb 091h,022h,052h,045h,041h,044h,059h,022h	;93ca   PRINT"READY"
	defb 000h	;93d2
l35020_fin:
; Un rato
l35050:
	defw l35050_fin,35050		;93d3   35050
	defb 082h,049h,0efh,011h,0d9h,01ch,0dch,005h,03ah	;93d7   FORI=0TO1500:
	defb 083h	;93e0   NEXT
	defb 000h	;93e1
l35050_fin:
; Borra
l35060:
	defw l35060_fin,35060		;93e2   35060
	defb 09fh	;93e6   CLS
	defb 000h	;93e7
l35060_fin:
; Vuelve
l35070:
	defw l35070_fin,35070		;93e8   35070
	defb 08eh	;93ec   RETURN
	defb 000h	;93ed
l35070_fin:

musica_de_exito:
; Rotulo del autor
l40000:
	defw l40000_fin,40000		;93ee   40000
	defb 03ah,08fh,0e6h,023h,073h,075h,063h,063h,065h,073h,073h,020h,06dh,075h,073h,069h,063h,023h	;93f2   '#success music#
	defb 000h	;9404
l40000_fin:
; La melodia
l40010:
	defw l40010_fin,40010		;9405   40010
	defb 041h,024h,0efh,022h,054h,032h,030h,030h,056h,031h,030h,04fh,034h,043h,045h,043h,047h,045h,047h,04fh,035h,043h,038h,045h	;9409   A$="T200V10O4CECGEGO5C8E8C8E2"
	defb 038h,043h,038h,045h,032h,022h	;9421
	defb 000h	;9427
l40010_fin:
; La misma, una octava mas arriba
l40015:
	defw l40015_fin,40015		;9428   40015
	defb 044h,024h,0efh,022h,054h,032h,030h,030h,056h,031h,030h,04fh,035h,043h,045h,043h,047h,045h,047h,04fh,036h,043h,038h,045h	;942c   D$="T200V10O5CECGEGO6C8E8C8E2"
	defb 038h,043h,038h,045h,032h,022h	;9444
	defb 000h	;944a
l40015_fin:
; El bajo
l40020:
	defw l40020_fin,40020		;944b   40020
	defb 042h,024h,0efh,022h,054h,032h,030h,030h,056h,031h,030h,04fh,032h,043h,032h,047h,032h,04fh,033h,043h,031h,043h,034h,02eh	;944f   B$="T200V10O2C2G2O3C1C4."
	defb 022h	;9467
	defb 000h	;9468
l40020_fin:
; Las tres a la vez
l40030:
	defw l40030_fin,40030		;9469   40030
	defb 0c1h,020h,041h,024h,02ch,044h,024h,02ch,042h,024h	;946d   PLAY A$,D$,B$
	defb 000h	;9477
l40030_fin:
; Vuelve
l40040:
	defw l40040_fin,40040		;9478   40040
	defb 08eh	;947c   RETURN
	defb 000h	;947d
l40040_fin:

puntos_amarillo_basic:
; Rotulo del autor
l45000:
	defw l45000_fin,45000		;947e   45000
	defb 03ah,08fh,0e6h,023h,059h,045h,04ch,04ch,04fh,057h,020h,053h,043h,04fh,052h,045h,020h,044h,049h,053h,050h,023h	;9482   '#YELLOW SCORE DISP#
	defb 000h	;9498
l45000_fin:
; YELLOW, abajo
l45010:
	defw l45010_fin,45010		;9499   45010
	defb 0d8h,00fh,00ah,02ch,00fh,015h,03ah	;949d   LOCATE10,21:
	defb 091h,022h,059h,045h,04ch,04ch,04fh,057h,022h,03bh	;94a4   PRINT"YELLOW";
	defb 000h	;94ae
l45010_fin:
; Las seis cifras
l45020:
	defw l45020_fin,45020		;94af   45020
	defb 049h,0efh,00fh,011h,03ah	;94b3   I=17:
	defb 082h,041h,0efh,00ch,000h,0eeh,0d9h,00ch,005h,0eeh,03ah	;94b8   FORA=&HEE00TO&HEE05:
	defb 044h,0efh,0ffh,097h,028h,041h,029h	;94c3   D=PEEK(A)
	defb 000h	;94ca
l45020_fin:
; De cifra a caracter
l45030:
	defw l45030_fin,45030		;94cb   45030
	defb 044h,0efh,044h,020h,0f7h,00ch,030h,000h	;94cf   D=D OR&H30
	defb 000h	;94d7
l45030_fin:
; Directa a la pantalla, en la fila 21
l45040:
	defw l45040_fin,45040		;94d8   45040
	defb 0c6h,0c9h,028h,016h,029h,0f1h,01ch,0a0h,002h,0f1h,049h,02ch,044h,03ah	;94dc   VPOKEBASE(5)+672+I,D:
	defb 049h,0efh,049h,0f1h,012h	;94ea   I=I+1
	defb 000h	;94ef
l45040_fin:
; La siguiente
l45050:
	defw l45050_fin,45050		;94f0   45050
	defb 083h	;94f4   NEXT
	defb 000h	;94f5
l45050_fin:
; Vuelve
l45100:
	defw l45100_fin,45100		;94f6   45100
	defb 08eh	;94fa   RETURN
	defb 000h	;94fb
l45100_fin:

puntos_azul_basic:
; Rotulo del autor
l46000:
	defw l46000_fin,46000		;94fc   46000
	defb 03ah,08fh,0e6h,023h,042h,04ch,055h,045h,020h,053h,043h,04fh,052h,045h,020h,044h,049h,053h,050h,033h	;9500   '#BLUE SCORE DISP3
	defb 000h	;9514
l46000_fin:
; BLUE, una fila mas abajo
l46005:
	defw l46005_fin,46005		;9515   46005
	defb 0d8h,00fh,00bh,02ch,00fh,016h,03ah	;9519   LOCATE11,22:
	defb 091h,022h,042h,04ch,055h,045h,022h,03bh	;9520   PRINT"BLUE";
	defb 000h	;9528
l46005_fin:
; Las seis cifras
l46010:
	defw l46010_fin,46010		;9529   46010
	defb 049h,0efh,00fh,011h,03ah	;952d   I=17:
	defb 082h,041h,0efh,00ch,006h,0eeh,0d9h,00ch,00bh,0eeh,03ah	;9532   FORA=&HEE06TO&HEE0B:
	defb 044h,0efh,0ffh,097h,028h,041h,029h	;953d   D=PEEK(A)
	defb 000h	;9544
l46010_fin:
; De cifra a caracter
l46020:
	defw l46020_fin,46020		;9545   46020
	defb 044h,0efh,044h,020h,0f7h,00ch,030h,000h	;9549   D=D OR&H30
	defb 000h	;9551
l46020_fin:
; Directa a la pantalla, en la fila 22
l46030:
	defw l46030_fin,46030		;9552   46030
	defb 0c6h,0c9h,028h,016h,029h,0f1h,01ch,0c0h,002h,0f1h,049h,02ch,044h,03ah	;9556   VPOKEBASE(5)+704+I,D:
	defb 049h,0efh,049h,0f1h,012h	;9564   I=I+1
	defb 000h	;9569
l46030_fin:
; La siguiente
l46040:
	defw l46040_fin,46040		;956a   46040
	defb 083h	;956e   NEXT
	defb 000h	;956f
l46040_fin:
; Vuelve
l46050:
	defw l46050_fin,46050		;9570   46050
	defb 08eh	;9574   RETURN
	defb 000h	;9575
l46050_fin:

; ===== LOS DOS FINALES =====
; Rotulo del autor
l50000:
	defw l50000_fin,50000		;9576   50000
	defb 03ah,08fh,0e6h,023h,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,023h	;957a   '#GAME OVER#
	defb 000h	;9588
l50000_fin:
; La melodia
l50005:
	defw l50005_fin,50005		;9589   50005
	defb 041h,024h,0efh,022h,054h,031h,033h,030h,056h,031h,030h,04fh,036h,043h,04fh,035h,042h,041h,047h,046h,045h,044h,043h,041h	;958d   A$="T130V10O6CO5BAGFEDCARBRO6CR"
	defb 052h,042h,052h,04fh,036h,043h,052h,022h	;95a5
	defb 000h	;95ad
l50005_fin:
; La misma, una octava mas abajo
l50006:
	defw l50006_fin,50006		;95ae   50006
	defb 042h,024h,0efh,022h,054h,031h,033h,030h,056h,031h,030h,04fh,035h,043h,04fh,034h,042h,041h,047h,046h,045h,044h,043h,041h	;95b2   B$="T130V10O5CO4BAGFEDCARBRO5CR"
	defb 052h,042h,052h,04fh,035h,043h,052h,022h	;95ca
	defb 000h	;95d2
l50006_fin:
; El bajo
l50007:
	defw l50007_fin,50007		;95d3   50007
	defb 043h,024h,0efh,022h,054h,031h,033h,030h,056h,031h,030h,04fh,033h,043h,032h,04fh,032h,041h,032h,047h,032h,042h,032h,041h	;95d7   C$="T130V10O3C2O2A2G2B2A2B2O3C2"
	defb 032h,042h,032h,04fh,033h,043h,032h,022h	;95ef
	defb 000h	;95f7
l50007_fin:
; Las tres a la vez
l50008:
	defw l50008_fin,50008		;95f8   50008
	defb 0c1h,041h,024h,02ch,042h,024h,02ch,043h,024h	;95fc   PLAYA$,B$,C$
	defb 000h	;9605
l50008_fin:
; Un rectangulo de doce por cuatro
l50010:
	defw l50010_fin,50010		;9606   50010
	defb 082h,059h,0efh,00fh,010h,0d9h,00fh,013h,03ah	;960a   FORY=16TO19:
	defb 082h,058h,0efh,00fh,00ah,0d9h,00fh,015h	;9613   FORX=10TO21
	defb 000h	;961b
l50010_fin:
; Con el caracter de la barra del tiempo llena
l50020:
	defw l50020_fin,50020		;961c   50020
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,059h,0f3h,00fh,020h,0f1h,058h,02ch,00ch,0a4h,000h	;9620   VPOKE BASE(5)+Y*32+X,&HA4
	defb 000h	;9631
l50020_fin:
; La siguiente casilla
l50030:
	defw l50030_fin,50030		;9632   50030
	defb 083h,03ah	;9636   NEXT:
	defb 083h	;9638   NEXT
	defb 000h	;9639
l50030_fin:
; GAME OVER. La rutina 69h esconde los sprites
l50040:
	defw l50040_fin,50040		;963a   50040
	defb 0d8h,020h,00fh,00bh,02ch,00fh,011h,03ah	;963e   LOCATE 11,17:
	defb 091h,022h,047h,041h,04dh,045h,022h,03bh,03ah	;9646   PRINT"GAME";:
	defb 0d8h,00fh,011h,02ch,00fh,011h,03ah	;964f   LOCATE17,17:
	defb 091h,022h,04fh,056h,045h,052h,022h,03bh,03ah	;9656   PRINT"OVER";:
	defb 097h,0ddh,0efh,00ch,069h,000h,03ah	;965f   DEFUSR=&H69:
	defb 058h,0efh,0ddh,028h,011h,029h	;9666   X=USR(0)
	defb 000h	;966c
l50040_fin:
; Los puntos, tambien los del azul si han jugado dos
l50045:
	defw l50045_fin,50045		;966d   50045
	defb 08dh,00dh,07dh,094h,03ah	;9671   GOSUB45000:
	defb 08bh,047h,0efh,013h,0dah	;9676   IFG=2THEN
	defb 08dh,00dh,0fbh,094h	;967b   GOSUB46000
	defb 000h	;967f
l50045_fin:
; Espera a que acabe la musica
l50050:
	defw l50050_fin,50050		;9680   50050
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;9684   IF PLAY(0) THEN
	defb 020h,00dh,07fh,096h	;968c    50050
	defb 000h	;9690
l50050_fin:
; Vuelve al bucle principal
l50060:
	defw l50060_fin,50060		;9691   50060
	defb 08eh	;9695   RETURN
	defb 000h	;9696
l50060_fin:
; Rotulo del autor. Aqui se llega al pasar la ultima escena
l60000:
	defw l60000_fin,60000		;9697   60000
	defb 03ah,08fh,0e6h,023h,047h,049h,056h,045h,020h,055h,050h,023h	;969b   '#GIVE UP#
	defb 000h	;96a7
l60000_fin:
; El mismo rectangulo
l60010:
	defw l60010_fin,60010		;96a8   60010
	defb 082h,059h,0efh,00fh,010h,0d9h,00fh,013h,03ah	;96ac   FORY=16TO19:
	defb 082h,058h,0efh,00fh,00ah,0d9h,00fh,015h	;96b5   FORX=10TO21
	defb 000h	;96bd
l60010_fin:
; Con el mismo caracter
l60020:
	defw l60020_fin,60020		;96be   60020
	defb 0c6h,020h,0c9h,028h,016h,029h,0f1h,059h,0f3h,00fh,020h,0f1h,058h,02ch,00ch,0a4h,000h	;96c2   VPOKE BASE(5)+Y*32+X,&HA4
	defb 000h	;96d3
l60020_fin:
; La siguiente casilla
l60030:
	defw l60030_fin,60030		;96d4   60030
	defb 083h,03ah	;96d8   NEXT:
	defb 083h	;96da   NEXT
	defb 000h	;96db
l60030_fin:
; Una errata: detras de OVER hay una b donde tenian que ir las comillas de cierre. Se imprimen la b y el punto y coma; la b no se ve, porque las minusculas no tienen color en esta pantalla, y queda un hueco y un ;
l60040:
	defw l60040_fin,60040		;96dc   60040
	defb 0d8h,020h,00fh,00bh,02ch,00fh,011h,03ah	;96e0   LOCATE 11,17:
	defb 091h,022h,047h,041h,04dh,045h,022h,03bh,03ah	;96e8   PRINT"GAME";:
	defb 0d8h,00fh,011h,02ch,00fh,011h,03ah	;96f1   LOCATE17,17:
	defb 091h,022h,04fh,056h,045h,052h,062h,03bh	;96f8   PRINT"OVERb;
	defb 000h	;9700
l60040_fin:
; Debajo, GIVE UP, y esconde los sprites
l60050:
	defw l60050_fin,60050		;9701   60050
	defb 0d8h,020h,00fh,00ch,02ch,00fh,012h,03ah	;9705   LOCATE 12,18:
	defb 091h,022h,047h,049h,056h,045h,022h,03bh,03ah	;970d   PRINT"GIVE";:
	defb 0d8h,00fh,012h,02ch,00fh,012h,03ah	;9716   LOCATE18,18:
	defb 091h,022h,055h,050h,022h,03bh,03ah	;971d   PRINT"UP";:
	defb 097h,0ddh,0efh,00ch,069h,000h,03ah	;9724   DEFUSR=&H69:
	defb 058h,0efh,0ddh,028h,011h,029h	;972b   X=USR(0)
	defb 000h	;9731
l60050_fin:
; Los puntos del amarillo
l60055:
	defw l60055_fin,60055		;9732   60055
	defb 08dh,00dh,07dh,094h	;9736   GOSUB45000
	defb 000h	;973a
l60055_fin:
; Un rato
l60060:
	defw l60060_fin,60060		;973b   60060
	defb 082h,049h,0efh,011h,0d9h,01ch,0a0h,00fh,03ah	;973f   FORI=0TO4000:
	defb 083h	;9748   NEXT
	defb 000h	;9749
l60060_fin:
; Vuelve al bucle principal
l60070:
	defw l60070_fin,60070		;974a   60070
	defb 08eh	;974e   RETURN
	defb 000h	;974f
l60070_fin:

trozo_de_musica:
; Rotulo del autor
l61000:
	defw l61000_fin,61000		;9750   61000
	defb 03ah,08fh,0e6h,050h,04ch,041h,059h,020h,054h,049h,054h,04ch,045h,020h,04dh,055h,053h,049h,043h	;9754   'PLAY TITLE MUSIC
	defb 000h	;9767
l61000_fin:
; Lee las tres voces y las pone a sonar detras de lo que quede
l61010:
	defw l61010_fin,61010		;9768   61010
	defb 087h,020h,041h,024h,02ch,042h,024h,02ch,043h,024h,03ah	;976c   READ A$,B$,C$:
	defb 0c1h,020h,041h,024h,02ch,042h,024h,02ch,043h,024h	;9777   PLAY A$,B$,C$
	defb 000h	;9781
l61010_fin:
; Un trozo mas
l61020:
	defw l61020_fin,61020		;9782   61020
	defb 050h,04ch,0efh,050h,04ch,0f1h,012h	;9786   PL=PL+1
	defb 000h	;978d
l61020_fin:
; Vuelve
l61030:
	defw l61030_fin,61030		;978e   61030
	defb 08eh	;9792   RETURN
	defb 000h	;9793
l61030_fin:

; No hay mas lineas
	defw 00000h		;9794

; ----------------------------------------------------------------------
; DATOS variables_del_autor: Las variables del BASIC de la ultima vez que el
;   autor lo probo: se paro en la portada, con W = 14. No las lee nadie
;   0x9796..0x97d0  (58 bytes)
DATA_variables_del_autor:
	defb 000h,002h,058h,000h,000h,000h,002h,059h,000h,00fh,000h,002h,04ah,000h,01ah,000h	; 9796  ..X....Y....J...
	defb 003h,044h,000h,002h,074h,089h,003h,041h,000h,00ah,095h,089h,002h,050h,04ch,001h	; 97a6  .D..t..A.....PL.
	defb 000h,003h,042h,000h,007h,0a0h,089h,003h,043h,000h,008h,0a8h,089h,002h,057h,000h	; 97b6  ..B.....C.....W.
	defb 00eh,000h,002h,04ch,053h,000h,000h,0eeh,0ffh,002h	; 97c6  ...LS.....

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX". No la lee nadie
;   0x97d0..0x97d9  (9 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h	; 97d0  ASCII-MSX

; ----------------------------------------------------------------------
; DATOS hueco_1: Relleno con algun byte suelto. No lo lee nadie
;   0x97d9..0xa000  (2087 bytes)
DATA_hueco_1:
	defb 011h,04dh,001h,000h,011h,000h,030h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 97d9  .M....0.........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 97e9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 97f9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9809  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9819  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9829  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9839  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9849  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9859  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9869  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9879  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9889  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9899  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98a9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98b9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98c9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98d9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98e9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 98f9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9909  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9919  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9929  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9939  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9949  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9959  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9969  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,076h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9979  .......v........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9989  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh	; 9999  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 99a9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 99b9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 99c9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 99d9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 99e9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0beh,000h,0ffh,000h,0ffh,002h,0ffh,000h,0ffh	; 99f9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a09  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a19  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a29  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a39  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a49  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a59  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a69  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a79  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a89  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9a99  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9aa9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ab9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ac9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ad9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ae9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9af9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,010h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b09  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b19  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b29  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b39  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b49  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b59  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b69  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b79  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b89  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9b99  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ba9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9bb9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9bc9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9bd9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9be9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9bf9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c09  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c19  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c29  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c39  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c49  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c59  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c69  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c79  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c89  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9c99  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ca9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9cb9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9cc9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9cd9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ce9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9cf9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d09  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d19  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d29  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d39  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d49  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d59  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d69  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0d7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d79  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d89  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9d99  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9da9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9db9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9dc9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9dd9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9de9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9df9  ................
	defb 000h,0ffh,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e09  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e19  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e29  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e39  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e49  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e59  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e69  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e79  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e89  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e99  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ea9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9eb9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ec9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ed9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ee9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ef9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f09  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f19  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f29  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f39  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f49  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f59  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f69  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0b3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f79  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f89  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f99  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9fa9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9fb9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9fc9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h,0ffh,000h,0ffh	; 9fd9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9fe9  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9ff9

; ----------------------------------------------------------------------
; DATOS creditos: Los creditos, en ingles. No salen en ninguna pantalla
;   0xa000..0xa0bd  (189 bytes)
DATA_creditos:
	defb 043h,04fh,04dh,045h,054h,020h,054h,041h,049h,04ch,020h,047h,041h,04dh,045h,020h	; a000  COMET TAIL GAME 
	defb 046h,04fh,052h,020h,04dh,053h,058h,020h,048h,04fh,04dh,045h,020h,043h,04fh,04dh	; a010  FOR MSX HOME COM
	defb 050h,055h,054h,045h,052h,020h,053h,059h,053h,054h,045h,04dh,00ah,00dh,043h,06fh	; a020  PUTER SYSTEM..Co
	defb 070h,079h,072h,069h,067h,068h,074h,020h,028h,043h,029h,020h,031h,039h,038h,033h	; a030  pyright (C) 1983
	defb 020h,062h,079h,020h,041h,053h,043h,049h,049h,020h,043h,06fh,02eh,00ah,00dh,057h	; a040   by ASCII Co...W
	defb 072h,069h,074h,074h,065h,06eh,020h,062h,079h,020h,048h,02eh,04eh,061h,067h,061h	; a050  ritten by H.Naga
	defb 068h,061h,072h,061h,00ah,00dh,04dh,075h,073h,069h,063h,020h,063h,06fh,06dh,070h	; a060  hara..Music comp
	defb 06fh,073h,065h,064h,020h,062h,079h,020h,04dh,02eh,04fh,06bh,075h,06dh,061h,020h	; a070  osed by M.Okuma 
	defb 026h,020h,059h,02eh,054h,061h,06bh,061h,06eh,06fh,00ah,00dh,053h,070h,065h,063h	; a080  & Y.Takano..Spec
	defb 069h,061h,06ch,020h,074h,068h,061h,06eh,06bh,073h,020h,074h,06fh,020h,054h,065h	; a090  ial thanks to Te
	defb 06eh,074h,073h,075h,020h,043h,06fh,06eh,073h,075h,06dh,065h,072h,020h,050h,072h	; a0a0  ntsu Consumer Pr
	defb 06fh,064h,075h,063h,074h,020h,049h,06eh,063h,02eh,00ah,00dh,000h	; a0b0  oduct Inc....

; ======================================================================
; CODIGO 0xa0bd..0xa575  (1208 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS TRES PARTIDAS =====
; ----------------------------------------------------------------------
un_jugador:		; USR de la linea 1040: el jugador lleva el cometa amarillo y el azul va solo
	push af			;a0bd
	ld (0ee24h),sp		;a0be   ; para salir de golpe desde cualquier sitio
	ld sp,0efffh		;a0c2   ; pila propia: el BASIC solo ha reservado hasta E5FF
	call carga_dibujos		;a0c5   ; letras, dibujos y colores
	call prepara_fichas		;a0c8   ; las dos fichas de cometa
	call dibuja_campo		;a0cb   ; el campo, sus paredes y la primera comida
	call pon_sprites		;a0ce   ; los dos sprites de las cabezas
	call elige_mandos		;a0d1   ; con que se juega: lo que se apreto al empezar
	call 00090h		;a0d4   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | el chip de sonido, callado
un_jugador_vuelta:		; Una vuelta mueve las dos cabezas un punto
	ld iy,(0ee1eh)		;a0d7   ; la espera del nivel elegido
	call espera		;a0db
	ld ix,0ee26h		;a0de   ; el amarillo
	ld a,(0ee26h)		;a0e2   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a0e5
	jp nz,un_jugador_fin		;a0e6   ; en cuanto choca, se acaba o sale, no hay mas
	call cometa_de_persona		;a0e9   ; la palanca y todo lo que hace un cometa
	call puntos_amarillo		;a0ec   ; sus puntos
	ld ix,0ee4ah		;a0ef   ; el azul
	ld a,(0ee4ah)		;a0f3   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a0f6
	jr z,un_jugador_azul		;a0f7   ; vivo
	dec a			;a0f9
	jr z,un_jugador_azul_muere		;a0fa   ; ha chocado: se consume
	dec a			;a0fc
	jr z,un_jugador_azul_fuera		;a0fd   ; ya no esta
	jr un_jugador_azul_muere		;a0ff   ; si ha salido por su puerta, se consume igual que si chocara
un_jugador_azul:
	call cometa_de_la_maquina		;a101   ; lo lleva la maquina
	jr un_jugador_se_tocan		;a104
un_jugador_azul_muere:
	ld iy,00500h		;a106   ; una espera de mas: por eso el juego va mas lento mientras se consume
	call espera		;a10a
	ld a,(0ee69h)		;a10d   ; el azul: el punto de la casilla, de 0 a 7
	inc a			;a110
	and 007h		;a111   ; una de cada ocho vueltas
	ld (0ee69h),a		;a113   ; el azul: el punto de la casilla, de 0 a 7
	jr nz,un_jugador_se_tocan		;a116
	call se_consume		;a118   ; pierde un trozo de cola
	jr un_jugador_se_tocan		;a11b
un_jugador_azul_fuera:
	call calla		;a11d   ; calla su voz
un_jugador_se_tocan:
	ld a,(0ee4ah)		;a120   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld b,a			;a123
	ld a,(0ee26h)		;a124   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or b			;a127
	jp nz,un_jugador_vuelta		;a128   ; si falta alguno de los dos, no hay choque que mirar
	ld a,(0ee4bh)		;a12b   ; el azul: columna
	ld b,a			;a12e
	ld a,(0ee27h)		;a12f   ; el amarillo: columna
	cp b			;a132
	jp nz,un_jugador_vuelta		;a133   ; en columnas distintas
	ld a,(0ee4ch)		;a136   ; el azul: fila
	ld b,a			;a139
	ld a,(0ee28h)		;a13a   ; el amarillo: fila
	cp b			;a13d
	jp nz,un_jugador_vuelta		;a13e   ; en filas distintas
	call estallido		;a141   ; las dos cabezas en la misma casilla: el estallido
	ld hl,(0ee3bh)		;a144   ; el amarillo: la cabeza en la cola circular
	ex de,hl			;a147
	ld hl,(0ee37h)		;a148   ; el amarillo: donde esta su cola circular
	add hl,de			;a14b   ; donde esta apuntada la casilla de la cabeza
	ld e,(hl)			;a14c
	inc hl			;a14d
	ld d,(hl)			;a14e
	ex de,hl			;a14f
	ld a,0c8h		;a150   ; el remolino del choque
	call 0004dh		;a152   ; BIOS WRTVRM - Writes data in VRAM
	ld a,001h		;a155   ; los dos han chocado
	ld (0ee26h),a		;a157   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld (0ee4ah),a		;a15a   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
un_jugador_fin:
	ld a,008h		;a15d   ; volumen de la voz A
	ld e,000h		;a15f
	call 00093h		;a161   ; BIOS WRTPSG - Writes data to PSG-register | volumen de la voz A, a cero
	inc a			;a164
	call 00093h		;a165   ; BIOS WRTPSG - Writes data to PSG-register | y el de la voz B
	ld sp,(0ee24h)		;a168   ; la pila del BASIC, como estaba
	pop af			;a16c
	ret			;a16d

; ----------------------------------------------------------------------
; ===== DOS JUGADORES =====
; ----------------------------------------------------------------------
dos_jugadores:		; USR de la linea 2040: una persona en cada cometa
	push af			;a16e
	ld (0ee24h),sp		;a16f   ; la pila del BASIC
	ld sp,0efffh		;a173   ; la misma pila propia
	call carga_dibujos		;a176   ; letras, dibujos y colores
	call prepara_fichas		;a179   ; las dos fichas
	call dibuja_campo		;a17c   ; el campo
	call pon_sprites		;a17f   ; los sprites
	call elige_mandos		;a182   ; joysticks o teclado
	call 00090h		;a185   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | calla el chip de sonido
dos_jugadores_vuelta:
	ld iy,(0ee20h)		;a188   ; la espera de dos jugadores: 256 menos que la de uno
	call espera		;a18c
	ld a,(0ee26h)		;a18f   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a192
	jr z,dos_jugadores_amarillo		;a193   ; el amarillo sigue
	ld a,(0ee4ah)		;a195   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a198
	jp nz,dos_jugadores_fin		;a199   ; no queda ninguno en juego
dos_jugadores_amarillo:
	ld ix,0ee26h		;a19c   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld a,(0ee26h)		;a1a0   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a1a3
	jr z,dos_jugadores_amarillo_vivo		;a1a4   ; en juego
	dec a			;a1a6
	jr z,dos_jugadores_amarillo_muere		;a1a7   ; ha chocado
	dec a			;a1a9
	jr z,dos_jugadores_amarillo_fuera		;a1aa   ; ya no esta
	jp dos_jugadores_fin		;a1ac   ; ha salido por su puerta: fin de la escena
dos_jugadores_amarillo_vivo:
	call cometa_de_persona		;a1af   ; su palanca
	call puntos_amarillo		;a1b2
	jr dos_jugadores_azul		;a1b5
dos_jugadores_amarillo_muere:
	ld iy,00500h		;a1b7   ; la espera de mas
	call espera		;a1bb
	ld a,(0ee45h)		;a1be   ; el amarillo: el punto de la casilla, de 0 a 7
	inc a			;a1c1
	and 007h		;a1c2   ; una de cada ocho vueltas
	ld (0ee45h),a		;a1c4   ; el amarillo: el punto de la casilla, de 0 a 7
	jr nz,dos_jugadores_azul		;a1c7
	call se_consume		;a1c9   ; se le va la cola
	jr dos_jugadores_azul		;a1cc
dos_jugadores_amarillo_fuera:
	call calla		;a1ce
dos_jugadores_azul:
	ld ix,0ee4ah		;a1d1   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld a,(0ee4ah)		;a1d5   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a1d8
	jr z,dos_jugadores_azul_vivo		;a1d9   ; en juego
	dec a			;a1db
	jr z,dos_jugadores_azul_muere		;a1dc   ; ha chocado
	dec a			;a1de
	jr z,dos_jugadores_azul_fuera		;a1df   ; ya no esta
	jr dos_jugadores_fin		;a1e1   ; ha salido: fin de la escena
dos_jugadores_azul_vivo:
	call cometa_de_persona		;a1e3   ; su palanca
	call puntos_azul		;a1e6   ; sus puntos, en la otra orilla
	jr dos_jugadores_se_tocan		;a1e9
dos_jugadores_azul_muere:
	ld iy,00500h		;a1eb   ; la espera de mas
	call espera		;a1ef
	ld a,(0ee69h)		;a1f2   ; el azul: el punto de la casilla, de 0 a 7
	inc a			;a1f5
	and 007h		;a1f6   ; una de cada ocho vueltas
	ld (0ee69h),a		;a1f8   ; el azul: el punto de la casilla, de 0 a 7
	jr nz,dos_jugadores_se_tocan		;a1fb
	call se_consume		;a1fd   ; se le va la cola
	jr dos_jugadores_se_tocan		;a200
dos_jugadores_azul_fuera:
	call calla		;a202
dos_jugadores_se_tocan:
	ld a,(0ee4ah)		;a205   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld b,a			;a208
	ld a,(0ee26h)		;a209   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or b			;a20c
	jp nz,dos_jugadores_vuelta		;a20d   ; falta uno: no se pueden tocar
	ld a,(0ee4bh)		;a210   ; el azul: columna
	ld b,a			;a213
	ld a,(0ee27h)		;a214   ; el amarillo: columna
	cp b			;a217
	jp nz,dos_jugadores_vuelta		;a218   ; otra columna
	ld a,(0ee4ch)		;a21b   ; el azul: fila
	ld b,a			;a21e
	ld a,(0ee28h)		;a21f   ; el amarillo: fila
	cp b			;a222
	jp nz,dos_jugadores_vuelta		;a223   ; otra fila
	call estallido		;a226   ; cabeza contra cabeza: el estallido
	ld hl,(0ee3bh)		;a229   ; el amarillo: la cabeza en la cola circular
	ex de,hl			;a22c
	ld hl,(0ee37h)		;a22d   ; el amarillo: donde esta su cola circular
	add hl,de			;a230
	ld e,(hl)			;a231
	inc hl			;a232
	ld d,(hl)			;a233
	ex de,hl			;a234
	ld a,0c8h		;a235   ; el remolino del choque
	call 0004dh		;a237   ; BIOS WRTVRM - Writes data in VRAM
	ld a,001h		;a23a   ; chocan los dos
	ld (0ee26h),a		;a23c   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld (0ee4ah),a		;a23f   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
dos_jugadores_fin:
	ld a,008h		;a242   ; volumen de la voz A
	ld e,000h		;a244
	call 00093h		;a246   ; BIOS WRTPSG - Writes data to PSG-register | calla la voz A
	inc a			;a249
	call 00093h		;a24a   ; BIOS WRTPSG - Writes data to PSG-register | y la B
	ld sp,(0ee24h)		;a24d   ; la pila del BASIC
	pop af			;a251
	ret			;a252

; ----------------------------------------------------------------------
; ===== LA DEMOSTRACION =====
; ----------------------------------------------------------------------
demostracion:		; USR de la linea 10120: la maquina lleva los dos cometas
	push af			;a253
	ld (0ee24h),sp		;a254   ; la pila del BASIC
	ld sp,0efffh		;a258   ; la misma pila propia
	call carga_dibujos		;a25b   ; letras, dibujos y colores
	call prepara_fichas		;a25e   ; las dos fichas
	call dibuja_campo		;a261   ; el campo
	call pon_sprites		;a264   ; los sprites
demostracion_vuelta:
	ld iy,(0ee22h)		;a267   ; siempre 0800h: menos de la mitad que en el nivel mas rapido
	call espera		;a26b
	xor a			;a26e   ; el espacio
	call 000d8h		;a26f   ; BIOS GTTRIG - Returns current trigger status
	or a			;a272
	jp nz,demostracion_fin		;a273   ; se acaba
	ld a,001h		;a276   ; el boton del joystick 1
	call 000d8h		;a278   ; BIOS GTTRIG - Returns current trigger status
	or a			;a27b
	jp nz,demostracion_fin		;a27c   ; se acaba
	ld a,002h		;a27f   ; el del joystick 2
	call 000d8h		;a281   ; BIOS GTTRIG - Returns current trigger status
	or a			;a284
	jp nz,demostracion_fin		;a285   ; se acaba
	ld ix,0ee26h		;a288   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld a,(0ee26h)		;a28c   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a28f
	jr z,demostracion_amarillo_vivo		;a290   ; en juego
	dec a			;a292
	jr z,demostracion_amarillo_muere		;a293   ; ha chocado
	dec a			;a295
	jr z,demostracion_amarillo_fuera		;a296   ; ya no esta
	jp demostracion_fin		;a298   ; ha salido por su puerta
demostracion_amarillo_vivo:
	call cometa_de_la_maquina		;a29b   ; lo lleva la maquina
	call puntos_amarillo		;a29e
	jr demostracion_azul		;a2a1
demostracion_amarillo_muere:
	ld iy,00500h		;a2a3
	call espera		;a2a7
	ld a,(0ee45h)		;a2aa   ; el amarillo: el punto de la casilla, de 0 a 7
	inc a			;a2ad
	and 007h		;a2ae   ; una de cada ocho vueltas
	ld (0ee45h),a		;a2b0   ; el amarillo: el punto de la casilla, de 0 a 7
	jr nz,demostracion_azul		;a2b3
	call se_consume		;a2b5   ; se le va la cola
	jr demostracion_azul		;a2b8
demostracion_amarillo_fuera:
	call calla		;a2ba
demostracion_azul:
	ld ix,0ee4ah		;a2bd   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld a,(0ee4ah)		;a2c1   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a2c4
	jr z,demostracion_azul_vivo		;a2c5   ; en juego
	dec a			;a2c7
	jr z,demostracion_azul_muere		;a2c8   ; ha chocado
	dec a			;a2ca
	jr z,demostracion_azul_fuera		;a2cb   ; ya no esta
	jp demostracion_fin		;a2cd
demostracion_azul_vivo:
	call cometa_de_la_maquina		;a2d0   ; tambien lo lleva la maquina
	call puntos_azul		;a2d3
	jr demostracion_quedan		;a2d6
demostracion_azul_muere:
	ld iy,00500h		;a2d8
	call espera		;a2dc
	ld a,(0ee69h)		;a2df   ; el azul: el punto de la casilla, de 0 a 7
	inc a			;a2e2
	and 007h		;a2e3   ; una de cada ocho vueltas
	ld (0ee69h),a		;a2e5   ; el azul: el punto de la casilla, de 0 a 7
	jr nz,demostracion_quedan		;a2e8
	call se_consume		;a2ea   ; se le va la cola
	jr demostracion_quedan		;a2ed
demostracion_azul_fuera:
	call calla		;a2ef
demostracion_quedan:
	ld a,(0ee26h)		;a2f2   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a2f5
	jr z,demostracion_se_tocan		;a2f6   ; el amarillo sigue
	ld a,(0ee4ah)		;a2f8   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or a			;a2fb
	jr nz,demostracion_fin		;a2fc   ; ninguno de los dos: fin
demostracion_se_tocan:
	ld a,(0ee4ah)		;a2fe   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld b,a			;a301
	ld a,(0ee26h)		;a302   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	or b			;a305
	jp nz,demostracion_vuelta		;a306   ; falta uno
	ld a,(0ee4bh)		;a309   ; el azul: columna
	ld b,a			;a30c
	ld a,(0ee27h)		;a30d   ; el amarillo: columna
	cp b			;a310
	jp nz,demostracion_vuelta		;a311   ; otra columna
	ld a,(0ee4ch)		;a314   ; el azul: fila
	ld b,a			;a317
	ld a,(0ee28h)		;a318   ; el amarillo: fila
	cp b			;a31b
	jp nz,demostracion_vuelta		;a31c   ; otra fila
	call estallido		;a31f   ; cabeza contra cabeza
	ld hl,(0ee3bh)		;a322   ; el amarillo: la cabeza en la cola circular
	ex de,hl			;a325
	ld hl,(0ee37h)		;a326   ; el amarillo: donde esta su cola circular
	add hl,de			;a329
	ld e,(hl)			;a32a
	inc hl			;a32b
	ld d,(hl)			;a32c
	ex de,hl			;a32d
	ld a,0c8h		;a32e   ; el remolino del choque
	call 0004dh		;a330   ; BIOS WRTVRM - Writes data in VRAM
	ld a,001h		;a333   ; chocan los dos
	ld (0ee26h),a		;a335   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld (0ee4ah),a		;a338   ; como esta el azul: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
demostracion_fin:
	ld a,008h		;a33b   ; volumen de la voz A
	ld e,000h		;a33d
	call 00093h		;a33f   ; BIOS WRTPSG - Writes data to PSG-register | calla la voz A
	inc a			;a342
	call 00093h		;a343   ; BIOS WRTPSG - Writes data to PSG-register | y la B
	ld sp,(0ee24h)		;a346   ; la pila del BASIC
	pop af			;a34a
	ret			;a34b

; ----------------------------------------------------------------------
; ===== UN COMETA, UNA VUELTA =====
; ----------------------------------------------------------------------
cometa_de_persona:		; IX, la ficha del cometa
	ld a,(ix+004h)		;a34c   ; hacia donde quiere ir
	cp 004h		;a34f   ; menos de 4: el giro pedido aun no se ha hecho, no se pregunta otra vez
	jr c,cometa_avanza		;a351
	call lee_palanca		;a353   ; la palanca, de 0 a 8
	or a			;a356
	jr z,cometa_avanza		;a357   ; suelta: sigue recto
	inc a			;a359
	srl a		;a35a   ; de las ocho direcciones a cuatro: 0 arriba, 1 derecha, 2 abajo, 3 izquierda
	dec a			;a35c
	cp (ix+003h)		;a35d   ; hacia donde va
	jr z,cometa_avanza		;a360   ; ya va hacia ahi
	ld (ix+004h),a		;a362   ; hacia donde quiere ir
cometa_avanza:
	call mueve_cabeza		;a365   ; la cabeza, un punto
	ld a,(ix+01fh)		;a368   ; el punto de la casilla, de 0 a 7
	or a			;a36b
	jr nz,cometa_vuelve		;a36c   ; solo al llegar justo a una casilla
	call calla		;a36e   ; calla su voz
	call entra_en_la_casilla		;a371   ; el cuerpo entra en la casilla nueva
	call descuenta		;a374   ; lo que crece y lo que encoge se descuentan
	call mueve_cola		;a377   ; mueve la cola, o crece
	call encoge		;a37a   ; o encoge
	call mira_la_casilla		;a37d   ; ¿que habia en la casilla?
	call gasta_tiempo		;a380   ; el tiempo para comer
cometa_vuelve:
	ret			;a383

; ----------------------------------------------------------------------
; ===== EL COMETA QUE LLEVA LA MAQUINA =====
; ----------------------------------------------------------------------
cometa_de_la_maquina:		; Mira que casillas de al lado estan libres y se acerca a su comida
	call mueve_cabeza		;a384   ; la cabeza, un punto
	ld a,(ix+004h)		;a387   ; hacia donde quiere ir
	cp 004h		;a38a
	jp c,maquina_avanza		;a38c   ; ya tiene decidido hacia donde
	call mira_alrededor		;a38f   ; las cuatro casillas de alrededor
	ld a,(ix+003h)		;a392   ; hacia donde va
	or a			;a395
	jr z,maquina_va_arriba		;a396   ; va hacia arriba
	dec a			;a398
	jr z,maquina_va_derecha		;a399   ; hacia la derecha
	dec a			;a39b
	jr z,maquina_va_abajo		;a39c   ; hacia abajo
	ld a,(ix+00ah)		;a39e   ; su comida: columna
	cp (ix+001h)		;a3a1   ; hacia la izquierda: ¿la comida esta por delante?
	jr nc,maquina_elige_altura		;a3a4   ; no: cambia a vertical
	jp quiere_izquierda		;a3a6
maquina_va_abajo:
	ld a,(ix+002h)		;a3a9   ; fila, en casillas
	cp (ix+009h)		;a3ac   ; su comida: fila
	jr nc,maquina_elige_lado		;a3af   ; ya ha llegado a su fila: cambia a horizontal
	jp quiere_abajo		;a3b1
maquina_va_derecha:
	ld a,(ix+001h)		;a3b4   ; columna, en casillas
	cp (ix+00ah)		;a3b7   ; su comida: columna
	jr nc,maquina_elige_altura		;a3ba   ; ya ha llegado a su columna: cambia a vertical
	jp quiere_derecha		;a3bc
maquina_va_arriba:
	ld a,(ix+009h)		;a3bf   ; su comida: fila
	cp (ix+002h)		;a3c2   ; fila, en casillas
	jr nc,maquina_elige_lado		;a3c5   ; ya ha llegado a su fila
	jr quiere_arriba		;a3c7
maquina_elige_lado:
	ld a,(ix+001h)		;a3c9   ; columna, en casillas
	cp (ix+00ah)		;a3cc   ; su comida: columna
	jp c,quiere_derecha		;a3cf   ; la comida queda a la derecha
	jp quiere_izquierda		;a3d2   ; a la izquierda
maquina_elige_altura:
	ld a,(ix+002h)		;a3d5   ; fila, en casillas
	cp (ix+009h)		;a3d8   ; su comida: fila
	jp c,quiere_abajo		;a3db   ; la comida queda mas abajo
quiere_arriba:		; Prueba arriba; si no puede, los otros lados, en un orden que depende de lo que estorba
	ld a,(0ee18h)		;a3de   ; lo que hay arriba
	or a			;a3e1
	ld b,000h		;a3e2   ; arriba
	jp z,maquina_decide		;a3e4   ; libre
	and 003h		;a3e7   ; un trozo de cometa dice en sus dos ultimos bits hacia donde iba
	cp 001h		;a3e9
	jr z,quiere_arriba_2		;a3eb   ; iba a la derecha: prueba antes la izquierda
	ld a,(0ee19h)		;a3ed   ; lo que hay a la derecha
	or a			;a3f0
	ld b,001h		;a3f1   ; derecha
	jp z,maquina_decide		;a3f3
	ld a,(0ee1bh)		;a3f6   ; lo que hay a la izquierda
	or a			;a3f9
	ld b,003h		;a3fa   ; izquierda
	jp z,maquina_decide		;a3fc
	ld a,(0ee1ah)		;a3ff   ; lo que hay abajo
	or a			;a402
	ld b,002h		;a403   ; abajo
	jp z,maquina_decide		;a405
	ld b,0ffh		;a408   ; encerrado: sigue recto, y chocara
	jp maquina_decide		;a40a
quiere_arriba_2:
	ld a,(0ee1bh)		;a40d   ; lo que hay a la izquierda
	or a			;a410
	ld b,003h		;a411   ; izquierda
	jp z,maquina_decide		;a413
	ld a,(0ee19h)		;a416   ; lo que hay a la derecha
	or a			;a419
	ld b,001h		;a41a   ; derecha
	jp z,maquina_decide		;a41c
	ld a,(0ee1ah)		;a41f   ; lo que hay abajo
	or a			;a422
	ld b,002h		;a423   ; abajo
	jp z,maquina_decide		;a425
	ld b,0ffh		;a428   ; encerrado
	jp maquina_decide		;a42a
quiere_derecha:
	ld a,(0ee19h)		;a42d   ; lo que hay a la derecha
	or a			;a430
	ld b,001h		;a431   ; derecha
	jp z,maquina_decide		;a433   ; libre
	and 003h		;a436
	jr z,quiere_derecha_2		;a438   ; lo que estorba iba hacia arriba: prueba antes abajo
	ld a,(0ee18h)		;a43a   ; lo que hay arriba
	or a			;a43d
	ld b,000h		;a43e   ; arriba
	jp z,maquina_decide		;a440
	ld a,(0ee1ah)		;a443   ; lo que hay abajo
	or a			;a446
	ld b,002h		;a447   ; abajo
	jp z,maquina_decide		;a449
	ld a,(0ee1bh)		;a44c   ; lo que hay a la izquierda
	or a			;a44f
	ld b,003h		;a450   ; izquierda
	jp z,maquina_decide		;a452
	ld b,0ffh		;a455   ; encerrado
	jp maquina_decide		;a457
quiere_derecha_2:
	ld a,(0ee1ah)		;a45a   ; lo que hay abajo
	or a			;a45d
	ld b,002h		;a45e   ; abajo
	jp z,maquina_decide		;a460
	ld a,(0ee18h)		;a463   ; lo que hay arriba
	or a			;a466
	ld b,000h		;a467   ; arriba
	jp z,maquina_decide		;a469
	ld a,(0ee1bh)		;a46c   ; lo que hay a la izquierda
	or a			;a46f
	ld b,003h		;a470   ; izquierda
	jp z,maquina_decide		;a472
	ld b,0ffh		;a475   ; encerrado
	jp maquina_decide		;a477
quiere_abajo:
	ld a,(0ee1ah)		;a47a   ; lo que hay abajo
	or a			;a47d
	ld b,002h		;a47e   ; abajo
	jp z,maquina_decide		;a480   ; libre
	and 003h		;a483
	cp 001h		;a485
	jr z,quiere_abajo_2		;a487   ; lo que estorba iba a la derecha: prueba antes la izquierda
	ld a,(0ee19h)		;a489   ; lo que hay a la derecha
	or a			;a48c
	ld b,001h		;a48d   ; derecha
	jr z,maquina_decide		;a48f
	ld a,(0ee1bh)		;a491   ; lo que hay a la izquierda
	or a			;a494
	ld b,003h		;a495   ; izquierda
	jr z,maquina_decide		;a497
	ld a,(0ee18h)		;a499   ; lo que hay arriba
	or a			;a49c
	ld b,000h		;a49d   ; arriba
	jr z,maquina_decide		;a49f
	ld b,0ffh		;a4a1   ; encerrado
	jr maquina_decide		;a4a3
quiere_abajo_2:
	ld a,(0ee1bh)		;a4a5   ; lo que hay a la izquierda
	or a			;a4a8
	ld b,003h		;a4a9   ; izquierda
	jr z,maquina_decide		;a4ab
	ld a,(0ee19h)		;a4ad   ; lo que hay a la derecha
	or a			;a4b0
	ld b,001h		;a4b1   ; derecha
	jr z,maquina_decide		;a4b3
	ld a,(0ee18h)		;a4b5   ; lo que hay arriba
	or a			;a4b8
	ld b,000h		;a4b9   ; arriba
	jr z,maquina_decide		;a4bb
	ld b,0ffh		;a4bd   ; encerrado
	jr maquina_decide		;a4bf
quiere_izquierda:
	ld a,(0ee1bh)		;a4c1   ; lo que hay a la izquierda
	or a			;a4c4
	ld b,003h		;a4c5   ; izquierda
	jr z,maquina_decide		;a4c7   ; libre
	and 003h		;a4c9
	jr z,quiere_izquierda_2		;a4cb   ; lo que estorba iba hacia arriba: prueba antes abajo
	ld a,(0ee18h)		;a4cd   ; lo que hay arriba
	or a			;a4d0
	ld b,000h		;a4d1   ; arriba
	jr z,maquina_decide		;a4d3
	ld a,(0ee1ah)		;a4d5   ; lo que hay abajo
	or a			;a4d8
	ld b,002h		;a4d9   ; abajo
	jr z,maquina_decide		;a4db
	ld a,(0ee19h)		;a4dd   ; lo que hay a la derecha
	or a			;a4e0
	ld b,001h		;a4e1   ; derecha
	jr z,maquina_decide		;a4e3
	ld b,0ffh		;a4e5   ; encerrado
	jr maquina_decide		;a4e7
quiere_izquierda_2:
	ld a,(0ee1ah)		;a4e9   ; lo que hay abajo
	or a			;a4ec
	ld b,002h		;a4ed   ; abajo
	jr z,maquina_decide		;a4ef
	ld a,(0ee18h)		;a4f1   ; lo que hay arriba
	or a			;a4f4
	ld b,000h		;a4f5   ; arriba
	jr z,maquina_decide		;a4f7
	ld a,(0ee19h)		;a4f9   ; lo que hay a la derecha
	or a			;a4fc
	ld b,001h		;a4fd   ; derecha
	jr z,maquina_decide		;a4ff
	ld b,0ffh		;a501   ; encerrado
maquina_decide:
	ld a,b			;a503
	ld (ix+004h),a		;a504   ; el giro, como si lo hubiera pedido una palanca
maquina_avanza:
	ld a,(ix+01fh)		;a507   ; el punto de la casilla, de 0 a 7
	or a			;a50a
	jr nz,maquina_vuelve		;a50b   ; solo al llegar justo a una casilla
	call calla		;a50d   ; calla su voz
	call entra_en_la_casilla		;a510   ; el cuerpo entra en la casilla nueva
	call descuenta		;a513   ; lo que crece y lo que encoge
	call mueve_cola		;a516   ; mueve la cola
	call encoge		;a519   ; o la encoge
	call mira_la_casilla		;a51c   ; ¿que habia en la casilla?
	call gasta_tiempo		;a51f   ; el tiempo para comer
maquina_vuelve:
	ret			;a522

; ----------------------------------------------------------------------
; ===== LA CABEZA Y EL CUERPO =====
; ----------------------------------------------------------------------
mueve_cabeza:		; Un punto; el giro solo se hace al empezar una casilla
	ld a,(ix+01fh)		;a523   ; el punto de la casilla, de 0 a 7
	inc a			;a526
	and 007h		;a527   ; ocho puntos, una casilla
	ld (ix+01fh),a		;a529   ; el punto de la casilla, de 0 a 7
	ld b,a			;a52c
	jr nz,mueve_cabeza_recto		;a52d   ; a mitad de casilla: sigue como iba
	ld a,(ix+004h)		;a52f   ; hacia donde quiere ir
	cp 004h		;a532
	jr nc,mueve_cabeza_recto		;a534   ; no se ha pedido giro
	ld l,a			;a536
	ld e,(ix+003h)		;a537   ; hacia donde va
	sub e			;a53a
	jr z,mueve_cabeza_paso		;a53b   ; ya iba asi
	and 003h		;a53d
	cp 001h		;a53f
	jr z,mueve_cabeza_paso		;a541   ; un cuarto de vuelta a la derecha
	cp 003h		;a543
	jr z,mueve_cabeza_paso		;a545   ; o a la izquierda; media vuelta no se puede
mueve_cabeza_recto:
	ld l,(ix+003h)		;a547   ; hacia donde va
mueve_cabeza_paso:		; L, hacia donde
	ld h,000h		;a54a
	add hl,hl			;a54c   ; dos bytes por direccion
	ld de,0a575h		;a54d   ; cuanto se mueve en cada una
	add hl,de			;a550
	ld a,(ix+006h)		;a551   ; columna de la cabeza, en puntos
	add a,(hl)			;a554   ; la columna, en puntos
	ld (ix+006h),a		;a555   ; columna de la cabeza, en puntos
	ld e,a			;a558
	inc hl			;a559
	ld a,(ix+005h)		;a55a   ; linea de la cabeza
	add a,(hl)			;a55d   ; la linea
	ld (ix+005h),a		;a55e   ; linea de la cabeza
	ld l,(ix+013h)		;a561   ; su sprite
	ld h,(ix+014h)		;a564   ; su sprite, parte alta
	call 0004dh		;a567   ; BIOS WRTVRM - Writes data in VRAM | linea del sprite
	inc hl			;a56a
	ld a,e			;a56b
	call 0004dh		;a56c   ; BIOS WRTVRM - Writes data in VRAM | columna
	inc hl			;a56f
	ld a,b			;a570   ; el dibujo cambia con el punto: ocho dibujos que laten
	call 0004dh		;a571   ; BIOS WRTVRM - Writes data in VRAM
	ret			;a574

; ----------------------------------------------------------------------
; DATOS paso_de_cada_direccion: Arriba, derecha, abajo e izquierda: cuanto
;   cambian la columna y la fila
;   0xa575..0xa57d  (8 bytes)
DATA_paso_de_cada_direccion:
	defb 000h,0ffh,001h,000h,000h,001h,0ffh,000h	; a575  ........

; ======================================================================
; CODIGO 0xa57d..0xa651  (212 bytes)
; ======================================================================


entra_en_la_casilla:		; Gira si toca, deja un trozo de cuerpo donde estaba la cabeza y apunta la casilla nueva
	ld b,(ix+003h)		;a57d   ; hacia donde va
	ld a,(ix+004h)		;a580   ; hacia donde quiere ir
	ld c,a			;a583
	cp 004h		;a584
	jr nc,deja_cuerpo		;a586   ; sin giro
	sub b			;a588
	jr z,gira_ya		;a589   ; la misma direccion
	and 003h		;a58b
	cp 001h		;a58d
	jr z,gira_derecha		;a58f   ; a la derecha
	cp 003h		;a591
	jr z,gira_izquierda		;a593   ; a la izquierda
	jr deja_cuerpo		;a595
gira_derecha:
	ld a,c			;a597
	add a,004h		;a598   ; dibujos 4 a 7: las esquinas de ese lado
	ld b,a			;a59a
	jr gira_ya		;a59b
gira_izquierda:
	ld a,c			;a59d
	add a,008h		;a59e   ; dibujos 8 a 0Bh: las del otro
	ld b,a			;a5a0
gira_ya:
	ld (ix+003h),c		;a5a1   ; hacia donde va
deja_cuerpo:		; B, el dibujo del trozo
	ld l,(ix+015h)		;a5a4   ; la cabeza, en la cola circular de casillas
	ld h,(ix+016h)		;a5a7   ; la cabeza en la cola, parte alta
	ld e,(ix+011h)		;a5aa   ; su cola circular
	ld d,(ix+012h)		;a5ad   ; su cola circular, parte alta
	add hl,de			;a5b0   ; en la memoria
	ld e,(hl)			;a5b1
	inc hl			;a5b2
	ld d,(hl)			;a5b3
	ex de,hl			;a5b4   ; la casilla de la pantalla que estaba apuntada
	ld a,b			;a5b5
	or (ix+008h)		;a5b6   ; 80h si es amarillo, 90h si es azul
	call 0004dh		;a5b9   ; BIOS WRTVRM - Writes data in VRAM | el trozo de cuerpo
	ld a,b			;a5bc
	and 003h		;a5bd   ; sin la esquina: hacia donde va
	ld (ix+003h),a		;a5bf   ; hacia donde va
	add a,a			;a5c2
	ld l,a			;a5c3
	ld h,000h		;a5c4
	ld bc,0a575h		;a5c6   ; cuanto se mueve
	add hl,bc			;a5c9
	ld a,(ix+001h)		;a5ca   ; columna, en casillas
	add a,(hl)			;a5cd   ; la columna, en casillas
	ld (ix+001h),a		;a5ce   ; columna, en casillas
	ld c,a			;a5d1
	ld b,000h		;a5d2
	inc hl			;a5d4
	ld a,(ix+002h)		;a5d5   ; fila, en casillas
	add a,(hl)			;a5d8   ; la fila
	ld (ix+002h),a		;a5d9   ; fila, en casillas
	ld l,a			;a5dc
	ld h,000h		;a5dd
	add hl,hl			;a5df   ; por 32
	add hl,hl			;a5e0
	add hl,hl			;a5e1
	add hl,hl			;a5e2
	add hl,hl			;a5e3
	add hl,bc			;a5e4
	ld bc,(0f3bdh)		;a5e5   ; mas donde empieza la pantalla
	add hl,bc			;a5e9
	ex de,hl			;a5ea
	ld l,(ix+015h)		;a5eb   ; la cabeza en la cola circular
	ld h,(ix+016h)		;a5ee   ; la cabeza en la cola, parte alta
	inc hl			;a5f1   ; dos bytes mas alla
	inc hl			;a5f2
	ld a,h			;a5f3
	and 003h		;a5f4   ; vuelve al principio al llegar a 1.024 bytes: 512 casillas
	ld h,a			;a5f6
	ld (ix+015h),l		;a5f7   ; la cabeza en la cola circular
	ld (ix+016h),h		;a5fa   ; la cabeza en la cola, parte alta
	ld c,(ix+011h)		;a5fd   ; su cola circular
	ld b,(ix+012h)		;a600   ; su cola circular, parte alta
	add hl,bc			;a603
	ld (hl),e			;a604   ; apunta la casilla nueva
	inc hl			;a605
	ld (hl),d			;a606
	ld a,0ffh		;a607   ; el giro ya esta hecho
	ld (ix+004h),a		;a609   ; hacia donde quiere ir
	ret			;a60c

; ----------------------------------------------------------------------
; ===== LO QUE HABIA EN LA CASILLA =====
; ----------------------------------------------------------------------
mira_la_casilla:
	ld a,(ix+002h)		;a60d   ; fila, en casillas
	cp 018h		;a610   ; fila 24, o -1 por arriba: ha salido de la pantalla
	jp nc,sale_de_la_pantalla		;a612
	ld l,(ix+011h)		;a615   ; su cola circular
	ld h,(ix+012h)		;a618   ; su cola circular, parte alta
	ld c,(ix+015h)		;a61b   ; la cabeza en la cola circular
	ld b,(ix+016h)		;a61e   ; la cabeza en la cola, parte alta
	add hl,bc			;a621
	ld e,(hl)			;a622
	inc hl			;a623
	ld d,(hl)			;a624
	ex de,hl			;a625   ; la casilla de la cabeza
	call 0004ah		;a626   ; BIOS RDVRM - Reads the content of VRAM | que hay
	or a			;a629
	ret z			;a62a   ; nada
	cp 08ch		;a62b   ; la comida amarilla
	jr z,come_amarilla		;a62d
	cp 09ch		;a62f   ; la azul
	jr z,come_azul		;a631
choca:
	ld a,001h		;a633
	ld (ix+000h),a		;a635   ; cualquier otra cosa lo mata: pared, cuerpo o puerta cerrada
	call estallido		;a638
	ret			;a63b
come_amarilla:
	push hl			;a63c
	call pone_comida		;a63d   ; pone otra amarilla
	ld (0ee2fh),bc		;a640   ; donde ha caido, para la maquina
	jr come		;a644
come_azul:
	push hl			;a646
	call pone_comida		;a647   ; pone otra azul
	ld (0ee53h),bc		;a64a   ; el azul: donde esta su comida
come:
	call suena		;a64e   ; suena una nota: los dos bytes que siguen

; ----------------------------------------------------------------------
; DATOS nota_de_comer: 0300h: 145 Hz
;   0xa651..0xa653  (2 bytes)
DATA_nota_de_comer:
	defb 000h,003h	; a651

; ======================================================================
; CODIGO 0xa653..0xa796  (323 bytes)
; ======================================================================


come_2:
	pop hl			;a653
	push af			;a654
	xor a			;a655
	call 0004dh		;a656   ; BIOS WRTVRM - Writes data in VRAM | borra la comida
	pop af			;a659
	and 0f0h		;a65a   ; el color de lo comido
	cp (ix+008h)		;a65c   ; su color: 80h amarillo, 90h azul
	jr z,come_la_suya		;a65f   ; la suya
	cp 080h		;a661
	jr z,come_la_amarilla_del_otro		;a663   ; se ha comido la amarilla
	ld a,(0ee56h)		;a665   ; el azul: lo que le falta por encoger
	add a,006h		;a668   ; el azul se queda sin 6 trozos
	ld (0ee56h),a		;a66a   ; el azul: lo que le falta por encoger
	jr come_la_del_otro		;a66d
come_la_amarilla_del_otro:
	ld a,(0ee32h)		;a66f   ; el amarillo: lo que le falta por encoger
	add a,006h		;a672   ; el amarillo se queda sin 6
	ld (0ee32h),a		;a674   ; el amarillo: lo que le falta por encoger
come_la_del_otro:
	ld a,(ix+00bh)		;a677   ; lo que le falta por crecer
	add a,003h		;a67a   ; el que se la come crece 3
	ld (ix+00bh),a		;a67c   ; lo que le falta por crecer
	jr suma_diez		;a67f
come_la_suya:
	ld a,(ix+00bh)		;a681   ; lo que le falta por crecer
	add a,006h		;a684   ; la propia: crece 6
	ld (ix+00bh),a		;a686   ; lo que le falta por crecer
suma_diez:
	inc (ix+00dh)		;a689   ; una comida mas, para el premio del final
	ld l,(ix+017h)		;a68c   ; sus seis cifras
	ld h,(ix+018h)		;a68f   ; sus puntos, parte alta
	inc hl			;a692   ; la quinta es la de las decenas
	inc hl			;a693
	inc hl			;a694
	inc hl			;a695
	ld a,(hl)			;a696
	inc a			;a697
suma_diez_lleva:
	cp 00ah		;a698
	jr c,llena_el_tiempo		;a69a   ; no se lleva nada
	sub 00ah		;a69c
	ld (hl),a			;a69e
	dec hl			;a69f   ; la cifra de la izquierda
	ld a,(hl)			;a6a0
	inc a			;a6a1   ; se lleva una
	jr suma_diez_lleva		;a6a2
llena_el_tiempo:
	ld (hl),a			;a6a4
	ld a,078h		;a6a5   ; 120 pasos: la barra del tiempo, entera
	ld (ix+007h),a		;a6a7   ; el tiempo para comer
	ld l,(ix+01bh)		;a6aa   ; el pie de su barra
	ld h,(ix+01ch)		;a6ad   ; el pie de su barra, parte alta
	ld de,0ffe0h		;a6b0   ; una fila mas arriba
	ld b,00fh		;a6b3   ; quince casillas de alto
llena_el_tiempo_bucle:
	ld a,0a4h		;a6b5   ; llena
	call 0004dh		;a6b7   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;a6ba
	djnz llena_el_tiempo_bucle		;a6bb
	ret			;a6bd
sale_de_la_pantalla:		; Solo vale por la puerta de su color
	ld l,(ix+015h)		;a6be   ; la cabeza en la cola circular
	ld h,(ix+016h)		;a6c1   ; la cabeza en la cola, parte alta
	dec hl			;a6c4
	dec hl			;a6c5   ; la casilla anterior: el hueco de la puerta
	ld a,h			;a6c6
	and 003h		;a6c7   ; la cola es circular
	ld h,a			;a6c9
	ld e,(ix+011h)		;a6ca   ; su cola circular
	ld d,(ix+012h)		;a6cd   ; su cola circular, parte alta
	add hl,de			;a6d0
	ld e,(hl)			;a6d1
	inc hl			;a6d2
	ld d,(hl)			;a6d3
	ex de,hl			;a6d4
	dec hl			;a6d5   ; la de su izquierda: el poste, que lleva el color de quien la abrio
	call 0004ah		;a6d6   ; BIOS RDVRM - Reads the content of VRAM
	and 0f0h		;a6d9
	cp (ix+008h)		;a6db   ; su color: 80h amarillo, 90h azul
	jp nz,choca		;a6de   ; la puerta del otro: choca
	ld a,003h		;a6e1   ; la suya: escena superada
	ld (ix+000h),a		;a6e3   ; como esta: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ret			;a6e6

; ----------------------------------------------------------------------
; ===== EL TIEMPO PARA COMER =====
; ----------------------------------------------------------------------
gasta_tiempo:
	ld a,(ix+007h)		;a6e7   ; el tiempo para comer
	dec a			;a6ea   ; dos menos en cada casilla: 60 casillas para comer
	dec a			;a6eb
	ld (ix+007h),a		;a6ec   ; el tiempo para comer
	jr z,sin_comer		;a6ef   ; se ha acabado
	srl a		;a6f1   ; una casilla de la barra por cada ocho
	srl a		;a6f3
	srl a		;a6f5
	ld l,(ix+01bh)		;a6f7   ; el pie de su barra
	ld h,(ix+01ch)		;a6fa   ; el pie de su barra, parte alta
	jr z,gasta_tiempo_pinta		;a6fd
	ld b,a			;a6ff
	ld de,0ffe0h		;a700   ; una fila mas arriba
gasta_tiempo_sube:
	add hl,de			;a703
	djnz gasta_tiempo_sube		;a704
gasta_tiempo_pinta:
	ld a,(ix+007h)		;a706   ; el tiempo para comer
	srl a		;a709
	and 003h		;a70b   ; cuanto queda de esa casilla, de 0 a 3
	or 0a0h		;a70d   ; los cinco trozos de la barra
	call 0004dh		;a70f   ; BIOS WRTVRM - Writes data in VRAM
	ret			;a712
sin_comer:
	ld a,078h		;a713   ; la barra, entera otra vez
	ld (ix+007h),a		;a715   ; el tiempo para comer
	ld a,(ix+00ch)		;a718   ; lo que le falta por encoger
	add a,006h		;a71b   ; y seis trozos menos de cola
	ld (ix+00ch),a		;a71d   ; lo que le falta por encoger
	ld l,(ix+01bh)		;a720   ; el pie de su barra
	ld h,(ix+01ch)		;a723   ; el pie de su barra, parte alta
	ld de,0ffe0h		;a726   ; una fila mas arriba
	ld b,00fh		;a729   ; quince casillas
sin_comer_bucle:
	ld a,0a4h		;a72b   ; llena
	call 0004dh		;a72d   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;a730
	djnz sin_comer_bucle		;a731
	ret			;a733

; ----------------------------------------------------------------------
; ===== CRECER Y ENCOGER =====
; ----------------------------------------------------------------------
descuenta:		; Lo que tiene que crecer y lo que tiene que encoger se anulan entre si
	ld a,(ix+00ch)		;a734   ; lo que le falta por encoger
	or a			;a737
	jr z,la_puerta		;a738   ; no hay nada que encoger
	ld a,(ix+00bh)		;a73a   ; lo que le falta por crecer
	or a			;a73d
	jr z,la_puerta		;a73e   ; ni que crecer
	sub (ix+00ch)		;a740   ; lo que le falta por encoger
	jr c,descuenta_encoge		;a743   ; encoge mas de lo que crece
	ld (ix+00bh),a		;a745   ; lo que le falta por crecer
	xor a			;a748
	ld (ix+00ch),a		;a749   ; lo que le falta por encoger
	jr la_puerta		;a74c
descuenta_encoge:
	neg		;a74e   ; lo que falta por encoger
	ld (ix+00ch),a		;a750   ; lo que le falta por encoger
	xor a			;a753
	ld (ix+00bh),a		;a754   ; lo que le falta por crecer
la_puerta:		; Se abre con una cola de 60 trozos y se cierra si vuelve a bajar
	ld a,(ix+00fh)		;a757   ; cuanto mide
	cp 03ch		;a75a   ; 60
	ld a,(ix+010h)		;a75c   ; cuanto mide, parte alta
	sbc a,000h		;a75f
	jr c,cierra_la_puerta		;a761   ; corta: cerrada
	ld l,(ix+019h)		;a763   ; donde esta su puerta
	ld h,(ix+01ah)		;a766   ; su puerta, parte alta
	ld a,(ix+008h)		;a769   ; su color: 80h amarillo, 90h azul
	or 00dh		;a76c   ; los postes, de su color
	ld b,a			;a76e
	call 0004dh		;a76f   ; BIOS WRTVRM - Writes data in VRAM | poste
	inc hl			;a772
	xor a			;a773   ; el hueco
	call 0004dh		;a774   ; BIOS WRTVRM - Writes data in VRAM | poste
	ld a,b			;a777
	inc hl			;a778
	call 0004dh		;a779   ; BIOS WRTVRM - Writes data in VRAM
	ret			;a77c
cierra_la_puerta:
	ld l,(ix+019h)		;a77d   ; su puerta
	ld h,(ix+01ah)		;a780   ; su puerta, parte alta
	ld b,003h		;a783   ; tres casillas
cierra_la_puerta_bucle:
	ld a,0a8h		;a785   ; pared
	call 0004dh		;a787   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;a78a
	djnz cierra_la_puerta_bucle		;a78b
	ret			;a78d
encoge:
	ld a,(ix+00ch)		;a78e   ; lo que le falta por encoger
	or a			;a791
	ret z			;a792   ; nada que encoger
	call suena		;a793   ; una nota grave: los dos bytes que siguen

; ----------------------------------------------------------------------
; DATOS nota_de_encoger: 0800h: 55 Hz
;   0xa796..0xa798  (2 bytes)
DATA_nota_de_encoger:
	defb 000h,008h	; a796

; ======================================================================
; CODIGO 0xa798..0xa7ec  (84 bytes)
; ======================================================================


encoge_2:
	dec (ix+00ch)		;a798   ; lo que le falta por encoger
	ld l,(ix+020h)		;a79b   ; el final de la cola
	ld h,(ix+021h)		;a79e   ; el final de la cola, parte alta
	ld d,h			;a7a1
	ld e,l			;a7a2
	inc hl			;a7a3
	inc hl			;a7a4
	ld a,h			;a7a5
	and 003h		;a7a6   ; la cola es circular
	ld (ix+020h),l		;a7a8   ; el final de la cola
	ld (ix+021h),a		;a7ab   ; el final de la cola, parte alta
	ex de,hl			;a7ae
	ld c,(ix+011h)		;a7af   ; su cola circular
	ld b,(ix+012h)		;a7b2   ; su cola circular, parte alta
	add hl,bc			;a7b5
	ld e,(hl)			;a7b6
	inc hl			;a7b7
	ld d,(hl)			;a7b8
	ex de,hl			;a7b9   ; la casilla del ultimo trozo
	xor a			;a7ba
	call 0004dh		;a7bb   ; BIOS WRTVRM - Writes data in VRAM | borrada
	ld l,(ix+00fh)		;a7be   ; cuanto mide
	ld h,(ix+010h)		;a7c1   ; cuanto mide, parte alta
	dec hl			;a7c4   ; un trozo menos
	ld (ix+00fh),l		;a7c5   ; cuanto mide
	ld (ix+010h),h		;a7c8   ; cuanto mide, parte alta
	ld a,l			;a7cb
	sub 002h		;a7cc
	ld a,h			;a7ce
	sbc a,000h		;a7cf
	ret nc			;a7d1   ; aun queda cola
	ld a,002h		;a7d2   ; se ha quedado sin cola: fuera
	ld (ix+000h),a		;a7d4   ; como esta: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld l,(ix+013h)		;a7d7   ; su sprite
	ld h,(ix+014h)		;a7da   ; su sprite, parte alta
	ld a,0d1h		;a7dd   ; linea 209: esconde la cabeza
	call 0004dh		;a7df   ; BIOS WRTVRM - Writes data in VRAM
	ret			;a7e2
mueve_cola:
	ld a,(ix+00bh)		;a7e3   ; lo que le falta por crecer
	or a			;a7e6
	jr z,$+24		;a7e7   ; no crece: la cola avanza
	call suena		;a7e9   ; una nota: los dos bytes que siguen

; ----------------------------------------------------------------------
; DATOS nota_de_crecer: 0500h: 87 Hz
;   0xa7ec..0xa7ee  (2 bytes)
DATA_nota_de_crecer:
	defb 000h,005h	; a7ec

; ======================================================================
; CODIGO 0xa7ee..0xa894  (166 bytes)
; ======================================================================


crece:
	dec (ix+00bh)		;a7ee   ; no borra el ultimo trozo, y asi la cola es uno mas larga
	ld c,(ix+00fh)		;a7f1   ; cuanto mide
	ld b,(ix+010h)		;a7f4   ; cuanto mide, parte alta
	inc bc			;a7f7
	ld (ix+00fh),c		;a7f8   ; cuanto mide
	ld (ix+010h),b		;a7fb   ; cuanto mide, parte alta
	ret			;a7fe
la_cola_avanza:
	ld l,(ix+020h)		;a7ff   ; el final de la cola
	ld h,(ix+021h)		;a802   ; el final de la cola, parte alta
	ld d,h			;a805
	ld e,l			;a806
	inc hl			;a807
	inc hl			;a808
	ld a,h			;a809
	and 003h		;a80a   ; la cola es circular
	ld (ix+020h),l		;a80c   ; el final de la cola
	ld (ix+021h),a		;a80f   ; el final de la cola, parte alta
	ex de,hl			;a812
	ld e,(ix+011h)		;a813   ; su cola circular
	ld d,(ix+012h)		;a816   ; su cola circular, parte alta
	add hl,de			;a819
	ld e,(hl)			;a81a
	inc hl			;a81b
	ld d,(hl)			;a81c
	ex de,hl			;a81d   ; la casilla del ultimo trozo
	xor a			;a81e
	call 0004dh		;a81f   ; BIOS WRTVRM - Writes data in VRAM | borrada
	ret			;a822

; ----------------------------------------------------------------------
; ===== EL SONIDO Y LOS MANDOS =====
; ----------------------------------------------------------------------
suena:		; La nota va detras de la llamada: tono fino y tono grueso
	pop hl			;a823   ; la direccion de vuelta es la de los datos
	ld e,(hl)			;a824   ; tono, parte fina
	inc hl			;a825
	ld d,(hl)			;a826   ; parte gruesa
	inc hl			;a827
	push hl			;a828   ; vuelve detras de ellos
	push af			;a829
	ld a,(ix+022h)		;a82a   ; la voz de este cometa
	call 00093h		;a82d   ; BIOS WRTPSG - Writes data to PSG-register | tono fino
	ld e,d			;a830
	inc a			;a831
	call 00093h		;a832   ; BIOS WRTPSG - Writes data to PSG-register | tono grueso
	ld e,00bh		;a835   ; volumen 11 de 15
	ld a,(ix+023h)		;a837   ; su voz: registro del volumen
	call 00093h		;a83a   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;a83d
	ret			;a83e
calla:
	ld e,000h		;a83f   ; volumen cero
	ld a,(ix+023h)		;a841   ; su voz: registro del volumen
	call 00093h		;a844   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a847
espera_sin_uso:		; Resto de otra version: restaba de la espera el dato que iba detras de la llamada
	pop hl			;a848   ; la direccion de vuelta
	ld e,(hl)			;a849
	inc hl			;a84a
	ld d,(hl)			;a84b
	inc hl			;a84c
	push hl			;a84d
	push iy		;a84e
	pop hl			;a850
	xor a			;a851
	sbc hl,de		;a852   ; la espera, menos ese dato
	push hl			;a854
	pop iy		;a855
	ret			;a857
lee_palanca:		; A, de 0 a 8 como STICK
	ld a,(ix+00eh)		;a858   ; que mando: 0 cursores, 1 y 2 joysticks, FF letras
	inc a			;a85b
	jr z,lee_letras		;a85c
	dec a			;a85e
	call 000d5h		;a85f   ; BIOS GTSTCK - Returns the joystick status | los cursores o un joystick
	ret			;a862
lee_letras:		; A S D W: cuatro bits, y de ahi a una direccion
	xor a			;a863
	ld e,a			;a864
	ld d,a			;a865
	ld a,002h		;a866   ; fila 2 del teclado
	call 00141h		;a868   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;a86b   ; la A: izquierda
	jr nz,lee_letras_d		;a86d
	set 3,e		;a86f
lee_letras_d:
	ld a,003h		;a871   ; fila 3
	call 00141h		;a873   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 1,a		;a876   ; la D: derecha
	jr nz,lee_letras_s		;a878
	set 1,e		;a87a
lee_letras_s:
	ld a,005h		;a87c   ; fila 5
	call 00141h		;a87e   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;a881   ; la S: abajo
	jr nz,lee_letras_w		;a883
	set 2,e		;a885
lee_letras_w:
	bit 4,a		;a887   ; la W: arriba
	jr nz,lee_letras_fin		;a889
	set 0,e		;a88b
lee_letras_fin:
	ex de,hl			;a88d
	ld bc,0a894h		;a88e   ; de los cuatro bits a una direccion
	add hl,bc			;a891
	ld a,(hl)			;a892
	ret			;a893

; ----------------------------------------------------------------------
; DATOS letras_a_direccion: Los cuatro bits de A S D W, a una direccion de
;   STICK
;   0xa894..0xa8a4  (16 bytes)
DATA_letras_a_direccion:
	defb 000h,001h,003h,002h,005h,000h,004h,003h,007h,008h,000h,001h,006h,007h,005h,000h	; a894  ................

; ======================================================================
; CODIGO 0xa8a4..0xa93e  (154 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LO QUE VE LA MAQUINA =====
; ----------------------------------------------------------------------
mira_alrededor:
	ld l,(ix+015h)		;a8a4   ; la cabeza en la cola circular
	ld h,(ix+016h)		;a8a7   ; la cabeza en la cola, parte alta
	ld c,(ix+011h)		;a8aa   ; su cola circular
	ld b,(ix+012h)		;a8ad   ; su cola circular, parte alta
	add hl,bc			;a8b0   ; donde esta apuntada la casilla de la cabeza
	ld e,(hl)			;a8b1
	inc hl			;a8b2
	ld d,(hl)			;a8b3
	ex de,hl			;a8b4
	ld (0ee1ch),hl		;a8b5   ; la casilla de la cabeza
	ld bc,0ffe0h		;a8b8   ; la de encima
	add hl,bc			;a8bb
	call 0004ah		;a8bc   ; BIOS RDVRM - Reads the content of VRAM
	ld (0ee18h),a		;a8bf   ; lo que hay arriba
	ld hl,(0ee1ch)		;a8c2   ; la casilla de la cabeza
	inc hl			;a8c5
	call 0004ah		;a8c6   ; BIOS RDVRM - Reads the content of VRAM
	ld (0ee19h),a		;a8c9   ; a la derecha
	ld hl,(0ee1ch)		;a8cc   ; la casilla de la cabeza
	ld bc,00020h		;a8cf
	add hl,bc			;a8d2
	call 0004ah		;a8d3   ; BIOS RDVRM - Reads the content of VRAM
	ld (0ee1ah),a		;a8d6   ; abajo
	ld hl,(0ee1ch)		;a8d9   ; la casilla de la cabeza
	dec hl			;a8dc
	call 0004ah		;a8dd   ; BIOS RDVRM - Reads the content of VRAM
	ld (0ee1bh),a		;a8e0   ; a la izquierda
	ld hl,0ee18h		;a8e3   ; lo que hay arriba
	ld b,004h		;a8e6   ; las cuatro
traduce_vecina:
	ld a,(hl)			;a8e8
	cp 08ch		;a8e9   ; las dos comidas cuentan como libre
	jr z,traduce_libre		;a8eb
	cp 09ch		;a8ed
	jr z,traduce_libre		;a8ef
	cp 0a8h		;a8f1   ; pared del borde
	jr z,traduce_pared		;a8f3
	cp 0b0h		;a8f5   ; pared de la escena
	jr z,traduce_pared		;a8f7
	jr traduce_siguiente		;a8f9   ; un cometa: se queda como esta
traduce_libre:
	xor a			;a8fb
	ld (hl),a			;a8fc
	jr traduce_siguiente		;a8fd
traduce_pared:		; Una pared no dice hacia donde iba: se inventa segun en que mitad este
	ld a,b			;a8ff
	and 001h		;a900
	jr z,traduce_pared_vertical		;a902   ; arriba o abajo
	ld a,(ix+002h)		;a904   ; fila, en casillas
	cp 00ch		;a907   ; fila 12, la mitad
	jr c,traduce_mitad_alta		;a909
	ld a,070h		;a90b   ; como si fuera hacia arriba
	ld (hl),a			;a90d
	jr traduce_siguiente		;a90e
traduce_mitad_alta:
	ld a,072h		;a910   ; hacia abajo
	ld (hl),a			;a912
traduce_pared_vertical:
	ld a,(ix+001h)		;a913   ; columna, en casillas
	cp 010h		;a916   ; columna 16, la mitad
	jr c,traduce_mitad_izquierda		;a918
	ld a,073h		;a91a   ; hacia la izquierda
	ld (hl),a			;a91c
	jr traduce_siguiente		;a91d
traduce_mitad_izquierda:
	ld a,071h		;a91f   ; hacia la derecha
	ld (hl),a			;a921
traduce_siguiente:
	inc hl			;a922
	djnz traduce_vecina		;a923
	ret			;a925
espera:		; IY entre ocho, vueltas
	push iy		;a926
	pop hl			;a928
	srl h		;a929   ; entre ocho
	rr l		;a92b
	srl h		;a92d
	rr l		;a92f
	srl h		;a931
	rr l		;a933
espera_bucle:
	ld a,l			;a935
	or h			;a936
	ret z			;a937
	dec hl			;a938
	jr espera_bucle		;a939
se_consume:		; Un cometa que ha chocado pierde un trozo
	call suena		;a93b   ; una nota: los dos bytes que siguen

; ----------------------------------------------------------------------
; DATOS nota_de_consumirse: 0500h: 87 Hz
;   0xa93e..0xa940  (2 bytes)
DATA_nota_de_consumirse:
	defb 000h,005h	; a93e

; ======================================================================
; CODIGO 0xa940..0xaad9  (409 bytes)
; ======================================================================


se_consume_2:
	ld l,(ix+020h)		;a940   ; el final de la cola
	ld h,(ix+021h)		;a943   ; el final de la cola, parte alta
	ld e,l			;a946
	ld d,h			;a947
	inc hl			;a948
	inc hl			;a949
	ld a,h			;a94a
	and 003h		;a94b   ; la cola es circular
	ld (ix+020h),l		;a94d   ; el final de la cola
	ld (ix+021h),a		;a950   ; el final de la cola, parte alta
	ex de,hl			;a953
	ld e,(ix+011h)		;a954   ; su cola circular
	ld d,(ix+012h)		;a957   ; su cola circular, parte alta
	add hl,de			;a95a
	ld e,(hl)			;a95b
	inc hl			;a95c
	ld d,(hl)			;a95d
	ex de,hl			;a95e   ; la casilla del ultimo trozo
	xor a			;a95f
	call 0004dh		;a960   ; BIOS WRTVRM - Writes data in VRAM | borrada
	ld l,(ix+00fh)		;a963   ; cuanto mide
	ld h,(ix+010h)		;a966   ; cuanto mide, parte alta
	dec hl			;a969   ; un trozo menos
	ld (ix+00fh),l		;a96a   ; cuanto mide
	ld (ix+010h),h		;a96d   ; cuanto mide, parte alta
	inc hl			;a970
	ld a,l			;a971
	sub 003h		;a972
	ld a,h			;a974
	sbc a,000h		;a975
	jr nc,se_consume_calla		;a977   ; aun queda
	ld l,(ix+013h)		;a979   ; su sprite
	ld h,(ix+014h)		;a97c   ; su sprite, parte alta
	ld a,0d1h		;a97f   ; linea 209: esconde la cabeza
	call 0004dh		;a981   ; BIOS WRTVRM - Writes data in VRAM
	ld a,002h		;a984   ; ya no esta
	ld (ix+000h),a		;a986   ; como esta: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
se_consume_calla:
	call calla		;a989
	ret			;a98c
estallido:		; Un golpe de tono grave que se apaga solo, en la voz C
	ld a,00bh		;a98d
	ld e,010h		;a98f   ; lo que tarda en apagarse, parte fina
	call 00093h		;a991   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ch		;a994   ; periodo de la envolvente
	ld e,027h		;a996   ; parte gruesa
	call 00093h		;a998   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00dh		;a99b   ; forma de la envolvente
	ld e,003h		;a99d   ; baja una vez y se queda callado
	call 00093h		;a99f   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,005h		;a9a2
	ld e,00ah		;a9a4   ; el tono de la voz C, parte gruesa
	call 00093h		;a9a6   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,004h		;a9a9   ; tono de la voz C, parte fina
	ld e,000h		;a9ab   ; la fina
	call 00093h		;a9ad   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00ah		;a9b0   ; volumen de la voz C
	ld e,010h		;a9b2   ; el volumen lo lleva la envolvente
	call 00093h		;a9b4   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;a9b7

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS Y LA PANTALLA =====
; ----------------------------------------------------------------------
carga_dibujos:		; USR de la linea 10020, y al empezar cada escena
	ld hl,(0f3c1h)		;a9b8   ; donde tiene el BASIC los dibujos de los caracteres
	ld bc,00008h		;a9bb
	xor a			;a9be
	call 00056h		;a9bf   ; BIOS FILVRM - Fills VRAM with value | el caracter 0, vacio
	ld hl,(0f3c1h)		;a9c2   ; donde estan los dibujos de los caracteres en la VRAM
	ld bc,00180h		;a9c5   ; el caracter 30h, el cero
	add hl,bc			;a9c8
	ld b,050h		;a9c9   ; diez cifras de ocho bytes
	ld de,0ff80h		;a9cb   ; dieciseis caracteres antes
copia_cifras:		; Las cifras, otra vez en 20h a 29h, para darles otro color
	call 0004ah		;a9ce   ; BIOS RDVRM - Reads the content of VRAM | un byte de la cifra
	push hl			;a9d1
	add hl,de			;a9d2
	call 0004dh		;a9d3   ; BIOS WRTVRM - Writes data in VRAM | copiado
	pop hl			;a9d6
	inc hl			;a9d7
	djnz copia_cifras		;a9d8
	ld hl,(0f3c1h)		;a9da   ; donde estan los dibujos de los caracteres en la VRAM
	ld bc,00150h		;a9dd   ; el caracter 2Ah
	add hl,bc			;a9e0
	ex de,hl			;a9e1
	ld hl,0ad8eh		;a9e2   ; los dos kanji de los marcadores
	ld bc,00010h		;a9e5
	call 0005ch		;a9e8   ; BIOS LDIRVM - Block transfers to VRAM from memory | a la VRAM
	ld hl,(0f3c1h)		;a9eb   ; donde estan los dibujos de los caracteres en la VRAM
	ld bc,00400h		;a9ee   ; el 80h
	add hl,bc			;a9f1
	ex de,hl			;a9f2
	ld hl,0ad9eh		;a9f3   ; los trozos del cometa, la comida y el poste
	ld bc,00070h		;a9f6
	call 0005ch		;a9f9   ; BIOS LDIRVM - Block transfers to VRAM from memory | el amarillo
	ld hl,(0f3c1h)		;a9fc   ; donde estan los dibujos de los caracteres en la VRAM
	ld bc,00480h		;a9ff   ; el 90h
	add hl,bc			;aa02
	ex de,hl			;aa03
	ld hl,0ad9eh		;aa04   ; los mismos
	ld bc,00070h		;aa07
	call 0005ch		;aa0a   ; BIOS LDIRVM - Block transfers to VRAM from memory | el azul: solo cambia el color
	ld hl,(0f3c1h)		;aa0d   ; donde estan los dibujos de los caracteres en la VRAM
	ld bc,00500h		;aa10   ; el A0h
	add hl,bc			;aa13
	ex de,hl			;aa14
	ld hl,0ae0eh		;aa15   ; la barra del tiempo
	ld bc,00028h		;aa18
	call 0005ch		;aa1b   ; BIOS LDIRVM - Block transfers to VRAM from memory | a la VRAM
	ld hl,(0f3c1h)		;aa1e   ; donde estan los dibujos de los caracteres en la VRAM
	ld bc,00540h		;aa21   ; el A8h
	add hl,bc			;aa24
	ld bc,00008h		;aa25
	ld a,0ffh		;aa28   ; macizo: la pared del borde
	call 00056h		;aa2a   ; BIOS FILVRM - Fills VRAM with value | ocho bytes iguales
	ld bc,00080h		;aa2d   ; el B8h
	add hl,bc			;aa30
	ld bc,00008h		;aa31
	call 00056h		;aa34   ; BIOS FILVRM - Fills VRAM with value | macizo: las orillas donde van los puntos
	ld hl,(0f3c1h)		;aa37   ; donde estan los dibujos de los caracteres en la VRAM
	ld bc,00580h		;aa3a   ; el B0h
	add hl,bc			;aa3d
	ex de,hl			;aa3e
	ld hl,0ae36h		;aa3f   ; la pared de las escenas
	ld bc,00008h		;aa42
	call 0005ch		;aa45   ; BIOS LDIRVM - Block transfers to VRAM from memory | a la VRAM
	ld hl,(0f3c1h)		;aa48   ; donde estan los dibujos de los caracteres en la VRAM
	ld de,00640h		;aa4b   ; el C8h
	add hl,de			;aa4e
	ex de,hl			;aa4f
	ld hl,0ae3eh		;aa50   ; el remolino del choque
	ld bc,00008h		;aa53
	call 0005ch		;aa56   ; BIOS LDIRVM - Block transfers to VRAM from memory | a la VRAM
	ld hl,(0f3bdh)		;aa59   ; donde empieza la pantalla en la VRAM
	ld bc,00300h		;aa5c   ; 768 casillas
	xor a			;aa5f
	call 00056h		;aa60   ; BIOS FILVRM - Fills VRAM with value | la pantalla, vacia
	ld de,(0f3bfh)		;aa63   ; donde estan los colores en la VRAM
	ld bc,00020h		;aa67
	ld hl,0ae46h		;aa6a   ; los colores
	call 0005ch		;aa6d   ; BIOS LDIRVM - Block transfers to VRAM from memory | a la VRAM
	ld de,(0f3c5h)		;aa70   ; donde estan los dibujos de los sprites en la VRAM
	ld hl,0ae66h		;aa74   ; los ocho sprites
	ld bc,00040h		;aa77
	call 0005ch		;aa7a   ; BIOS LDIRVM - Block transfers to VRAM from memory | a la VRAM
	ret			;aa7d
prepara_fichas:
	ld de,0ee26h		;aa7e   ; como esta el amarillo: 0 en juego, 1 ha chocado, 2 fuera, 3 ha salido
	ld hl,0aad9h		;aa81   ; las dos fichas, como empiezan
	ld bc,00048h		;aa84
	ldir		;aa87   ; a la memoria
	ld hl,002ddh		;aa89   ; fila 22, columna 29: abajo a la derecha
	ld bc,(0f3bdh)		;aa8c   ; donde empieza la pantalla en la VRAM
	add hl,bc			;aa90
	ld (0e600h),hl		;aa91   ; la primera casilla del amarillo
	ld hl,00022h		;aa94   ; fila 1, columna 2: arriba a la izquierda
	add hl,bc			;aa97
	ld (0ea00h),hl		;aa98   ; la primera del azul
	xor a			;aa9b
	call 00087h		;aa9c   ; BIOS CALATR - Returns the address of the sprite attribute table | donde esta el sprite 0
	ld (0ee39h),hl		;aa9f   ; el amarillo: su sprite en la VRAM
	ld a,001h		;aaa2
	call 00087h		;aaa4   ; BIOS CALATR - Returns the address of the sprite attribute table | y el 1
	ld (0ee5dh),hl		;aaa7   ; el azul: su sprite en la VRAM
	ld hl,0000eh		;aaaa   ; arriba, columna 14
	ld bc,(0f3bdh)		;aaad   ; donde empieza la pantalla en la VRAM
	add hl,bc			;aab1
	ld (0ee3fh),hl		;aab2   ; la puerta del amarillo
	ld hl,002eeh		;aab5   ; abajo, columna 14
	add hl,bc			;aab8
	ld (0ee63h),hl		;aab9   ; la del azul
	ld hl,001dfh		;aabc   ; fila 14, columna 31
	add hl,bc			;aabf
	ld (0ee41h),hl		;aac0   ; el pie de la barra del amarillo
	ld hl,001c0h		;aac3   ; fila 14, columna 0
	add hl,bc			;aac6
	ld (0ee65h),hl		;aac7   ; la del azul
	ld hl,0023fh		;aaca   ; fila 17, columna 31
	add hl,bc			;aacd
	ld (0ee43h),hl		;aace   ; el amarillo: donde van sus puntos
	ld hl,00220h		;aad1   ; fila 17, columna 0
	add hl,bc			;aad4
	ld (0ee67h),hl		;aad5   ; el azul: donde van sus puntos
	ret			;aad8

; ----------------------------------------------------------------------
; DATOS fichas_del_principio: Las dos fichas de cometa, 36 bytes cada una,
;   como empiezan una escena
;   0xaad9..0xab21  (72 bytes)
DATA_fichas_del_principio:
	defb 000h,01dh,016h,000h,0ffh,0b6h,0e8h,078h,080h,000h,000h,00ah,000h,000h,001h,001h	; aad9  .......x........
	defb 000h,000h,0e6h,000h,000h,000h,000h,000h,0eeh,000h,000h,000h,000h,000h,000h,000h	; aae9  ................
	defb 000h,000h,000h,008h,000h,002h,001h,002h,0ffh,000h,010h,078h,090h,000h,000h,00ah	; aaf9  ...........x....
	defb 000h,000h,0ffh,001h,000h,000h,0eah,000h,000h,000h,000h,006h,0eeh,000h,000h,000h	; ab09  ................
	defb 000h,000h,000h,000h,000h,000h,002h,009h	; ab19  ........

; ======================================================================
; CODIGO 0xab21..0xabde  (189 bytes)
; ======================================================================


dibuja_campo:
	ld de,0ee12h		;ab21   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0abdeh		;ab24   ; la barra del tiempo de la izquierda
	ld bc,00005h		;ab27
	ldir		;ab2a
	call dibuja_linea		;ab2c   ; la dibuja
	ld de,0ee12h		;ab2f   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0abe3h		;ab32   ; la de la derecha
	ld bc,00005h		;ab35
	ldir		;ab38
	call dibuja_linea		;ab3a   ; la dibuja
	ld de,0ee12h		;ab3d   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0abe8h		;ab40   ; la orilla de los puntos, izquierda
	ld bc,00005h		;ab43
	ldir		;ab46
	call dibuja_linea		;ab48   ; la dibuja
	ld de,0ee12h		;ab4b   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0abedh		;ab4e   ; y la derecha
	ld bc,00005h		;ab51
	ldir		;ab54
	call dibuja_linea		;ab56   ; la dibuja
	ld de,0ee12h		;ab59   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0abf2h		;ab5c   ; la pared de la izquierda
	ld bc,00005h		;ab5f
	ldir		;ab62
	call dibuja_linea		;ab64   ; la dibuja
	ld de,0ee12h		;ab67   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0abf7h		;ab6a   ; la de abajo
	ld bc,00005h		;ab6d
	ldir		;ab70
	call dibuja_linea		;ab72   ; la dibuja
	ld de,0ee12h		;ab75   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0abfch		;ab78   ; la de la derecha
	ld bc,00005h		;ab7b
	ldir		;ab7e
	call dibuja_linea		;ab80   ; la dibuja
	ld de,0ee12h		;ab83   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld hl,0ac01h		;ab86   ; la de arriba
	ld bc,00005h		;ab89
	ldir		;ab8c
	call dibuja_linea		;ab8e   ; la dibuja
	ld hl,(0ee0ch)		;ab91   ; la escena, desde 0
	add hl,hl			;ab94   ; dos bytes por escena
	ld bc,0b000h		;ab95   ; la tabla de las escenas
	add hl,bc			;ab98
	ld e,(hl)			;ab99
	inc hl			;ab9a
	ld d,(hl)			;ab9b
	ex de,hl			;ab9c   ; su lista de paredes
dibuja_paredes:		; Cuatro bytes por pared: de donde a donde
	ld a,(hl)			;ab9d
	or a			;ab9e
	jr z,dibuja_marcadores		;ab9f   ; un cero: no hay mas
	ld de,0ee12h		;aba1   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld b,004h		;aba4   ; columna y fila de un extremo y del otro
dibuja_paredes_copia:
	ex de,hl			;aba6
	ld (hl),a			;aba7   ; al trabajo
	inc hl			;aba8
	ex de,hl			;aba9
	inc hl			;abaa
	ld a,(hl)			;abab
	djnz dibuja_paredes_copia		;abac
	ld a,0b0h		;abae   ; con ladrillo
	ld (0ee16h),a		;abb0   ; la linea: con que caracter
	push hl			;abb3
	call dibuja_linea		;abb4   ; la dibuja
	pop hl			;abb7
	jr dibuja_paredes		;abb8
dibuja_marcadores:
	call puntos_amarillo		;abba   ; los puntos del amarillo
	ld a,(0ee0eh)		;abbd   ; jugadores: 0 uno, 1 dos
	or a			;abc0
	jr z,dibuja_marcador_vidas		;abc1   ; solo hay un jugador
	call puntos_azul		;abc3   ; los del azul
	jr pone_comidas		;abc6
dibuja_marcador_vidas:
	call dibuja_vidas		;abc8   ; en vez de los del azul, las vidas
pone_comidas:
	ld a,08ch		;abcb   ; la comida amarilla
	call pone_comida		;abcd   ; en cualquier sitio vacio
	ld (0ee2fh),bc		;abd0   ; el amarillo: donde esta su comida
	ld a,09ch		;abd4   ; la azul
	call pone_comida		;abd6   ; en otro
	ld (0ee53h),bc		;abd9   ; el azul: donde esta su comida
	ret			;abdd

; ----------------------------------------------------------------------
; DATOS lineas_del_campo: Ocho lineas de cinco bytes: columna y fila de los
;   dos extremos, y con que caracter
;   0xabde..0xac06  (40 bytes)
DATA_lineas_del_campo:
	defb 000h,000h,000h,00eh,0a4h,01fh,000h,01fh,00eh,0a4h,000h,00fh,000h,017h,0b8h,01fh	; abde  ................
	defb 00fh,01fh,017h,0b8h,001h,000h,001h,017h,0a8h,001h,017h,01eh,017h,0a8h,01eh,000h	; abee  ................
	defb 01eh,017h,0a8h,001h,000h,01eh,000h,0a8h	; abfe  ........

; ======================================================================
; CODIGO 0xac06..0xad8e  (392 bytes)
; ======================================================================


pone_comida:		; A, cual. Devuelve en B la columna y en C la fila
	push af			;ac06
pone_comida_prueba:
	call azar		;ac07   ; un numero al azar
	and 01fh		;ac0a   ; de 0 a 31
	cp 01ch		;ac0c
	jr nc,pone_comida_prueba		;ac0e   ; de 28 en adelante, otro
	inc a			;ac10
	inc a			;ac11   ; columna de 2 a 29
	ld b,a			;ac12
	ld e,a			;ac13
	ld d,000h		;ac14
pone_comida_fila:
	call azar		;ac16   ; otro numero
	and 01fh		;ac19
	cp 016h		;ac1b
	jr nc,pone_comida_fila		;ac1d   ; de 22 en adelante, otro
	inc a			;ac1f   ; fila de 1 a 22
	ld c,a			;ac20
	ld a,(0ee27h)		;ac21   ; el amarillo: columna
	cp b			;ac24
	jr nz,pone_comida_azul		;ac25
	ld a,(0ee28h)		;ac27   ; el amarillo: fila
	cp c			;ac2a
	jr z,pone_comida_prueba		;ac2b   ; ahi esta la cabeza del amarillo
pone_comida_azul:
	ld a,(0ee4bh)		;ac2d   ; el azul: columna
	cp b			;ac30
	jr nz,pone_comida_mira		;ac31
	ld a,(0ee4ch)		;ac33   ; el azul: fila
	cp c			;ac36
	jr z,pone_comida_prueba		;ac37   ; ahi esta la del azul
pone_comida_mira:
	push bc			;ac39
	ld l,c			;ac3a
	ld h,000h		;ac3b
	add hl,hl			;ac3d   ; por 32
	add hl,hl			;ac3e
	add hl,hl			;ac3f
	add hl,hl			;ac40
	add hl,hl			;ac41
	add hl,de			;ac42
	ld de,(0f3bdh)		;ac43   ; donde empieza la pantalla en la VRAM
	add hl,de			;ac47
	call 0004ah		;ac48   ; BIOS RDVRM - Reads the content of VRAM | que hay en la casilla
	pop bc			;ac4b
	or a			;ac4c
	jr nz,pone_comida_prueba		;ac4d   ; ocupada: a buscar otra
	pop af			;ac4f
	push af			;ac50
	call 0004dh		;ac51   ; BIOS WRTVRM - Writes data in VRAM | la comida
	pop af			;ac54
	ret			;ac55
azar:		; A, un numero al azar
	push de			;ac56
	push hl			;ac57
	push bc			;ac58
	ld hl,(0ee0fh)		;ac59   ; el azar
	ld b,h			;ac5c
	ld c,l			;ac5d
	add hl,hl			;ac5e   ; por 2
	ld d,h			;ac5f
	ld e,l			;ac60
	add hl,hl			;ac61   ; por 4
	add hl,hl			;ac62   ; por 8
	add hl,hl			;ac63   ; por 16
	add hl,de			;ac64   ; por 18
	add hl,bc			;ac65   ; por 19
	ld de,0220fh		;ac66   ; mas 8.719
	add hl,de			;ac69
	ld a,h			;ac6a   ; se usa el byte alto
	ld (0ee0fh),hl		;ac6b   ; el azar
	pop bc			;ac6e
	pop hl			;ac6f
	pop de			;ac70
	ret			;ac71

; ----------------------------------------------------------------------
; ===== LINEAS DE CARACTERES Y MARCADORES =====
; ----------------------------------------------------------------------
dibuja_linea:		; De una casilla a otra, en horizontal o en vertical, con el caracter de EE16
	ld hl,0ee12h		;ac72   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld a,(0ee14h)		;ac75   ; la linea: columna del otro extremo
	cp (hl)			;ac78
	jr z,dibuja_vertical		;ac79   ; la misma columna: vertical
	jr nc,dibuja_horizontal		;ac7b   ; ya estan en orden
	ld b,(hl)			;ac7d
	ld (hl),a			;ac7e   ; los cambia: de izquierda a derecha
	ld a,b			;ac7f
dibuja_horizontal:
	ld e,(hl)			;ac80
	sub e			;ac81
	inc a			;ac82   ; cuantas casillas
	ld b,a			;ac83
	xor a			;ac84
	ld h,a			;ac85
	push bc			;ac86
	ld a,(0ee13h)		;ac87   ; la linea: fila de un extremo
	ld l,a			;ac8a
	ld b,005h		;ac8b   ; la fila, por 32
dibuja_horizontal_por32:
	sla l		;ac8d
	rl h		;ac8f
	djnz dibuja_horizontal_por32		;ac91
	xor a			;ac93
	ld d,a			;ac94
	add hl,de			;ac95   ; mas la columna
	ld bc,(0f3bdh)		;ac96   ; mas donde empieza la pantalla
	add hl,bc			;ac9a
	pop bc			;ac9b
dibuja_horizontal_bucle:
	ld a,(0ee16h)		;ac9c   ; la linea: con que caracter
	call 0004dh		;ac9f   ; BIOS WRTVRM - Writes data in VRAM | una casilla
	inc hl			;aca2
	djnz dibuja_horizontal_bucle		;aca3
	ret			;aca5
dibuja_vertical:
	ld hl,0ee13h		;aca6   ; la linea: fila de un extremo
	ld a,(0ee15h)		;aca9   ; la linea: fila del otro extremo
	cp (hl)			;acac
	jr nc,dibuja_vertical_empieza		;acad   ; ya estan en orden
	ld b,(hl)			;acaf
	ld (hl),a			;acb0   ; los cambia: de arriba abajo
	ld a,b			;acb1
dibuja_vertical_empieza:
	ld e,(hl)			;acb2
	sub e			;acb3
	inc a			;acb4   ; cuantas casillas
	ld b,a			;acb5
	push bc			;acb6
	xor a			;acb7
	ld h,a			;acb8
	ld l,e			;acb9
	ld b,005h		;acba   ; la fila, por 32
dibuja_vertical_por32:
	sla l		;acbc
	rl h		;acbe
	djnz dibuja_vertical_por32		;acc0
	ld a,(0ee12h)		;acc2   ; la linea que se dibuja: columna y fila de un extremo, y las del otro
	ld c,a			;acc5
	add hl,bc			;acc6
	ld bc,(0f3bdh)		;acc7   ; donde empieza la pantalla en la VRAM
	add hl,bc			;accb
	ld de,00020h		;accc   ; una fila
	pop bc			;accf
dibuja_vertical_bucle:
	ld a,(0ee16h)		;acd0   ; la linea: con que caracter
	call 0004dh		;acd3   ; BIOS WRTVRM - Writes data in VRAM | una casilla
	add hl,de			;acd6
	djnz dibuja_vertical_bucle		;acd7
	ret			;acd9
puntos_amarillo:		; En vertical, a la derecha
	ld de,0023fh		;acda   ; fila 17, columna 31
	ld hl,(0f3bdh)		;acdd   ; donde empieza la pantalla en la VRAM
	add hl,de			;ace0
	push hl			;ace1
	ld hl,0ee00h		;ace2   ; los puntos del amarillo, una cifra por byte
	ld b,006h		;ace5   ; seis cifras
	ld de,00020h		;ace7   ; una fila
puntos_amarillo_bucle:
	ld a,(hl)			;acea
	or 020h		;aceb   ; las cifras copiadas, de 20h a 29h
	ex (sp),hl			;aced
	call 0004dh		;acee   ; BIOS WRTVRM - Writes data in VRAM | una cifra
	add hl,de			;acf1
	ex (sp),hl			;acf2
	inc hl			;acf3
	djnz puntos_amarillo_bucle		;acf4
	pop hl			;acf6
	ld a,02ah		;acf7   ; debajo, el kanji de los puntos
	call 0004dh		;acf9   ; BIOS WRTVRM - Writes data in VRAM
	ret			;acfc
puntos_azul:		; En vertical, a la izquierda
	ld de,00220h		;acfd   ; fila 17, columna 0
	ld hl,(0f3bdh)		;ad00   ; donde empieza la pantalla en la VRAM
	add hl,de			;ad03
	push hl			;ad04
	ld hl,0ee06h		;ad05   ; los puntos del azul, una cifra por byte
	ld b,006h		;ad08   ; seis cifras
	ld de,00020h		;ad0a   ; una fila
puntos_azul_bucle:
	ld a,(hl)			;ad0d
	or 020h		;ad0e   ; las cifras copiadas
	ex (sp),hl			;ad10
	call 0004dh		;ad11   ; BIOS WRTVRM - Writes data in VRAM | una cifra
	add hl,de			;ad14
	ex (sp),hl			;ad15
	inc hl			;ad16
	djnz puntos_azul_bucle		;ad17
	pop hl			;ad19
	ld a,02ah		;ad1a   ; debajo, el kanji de los puntos
	call 0004dh		;ad1c   ; BIOS WRTVRM - Writes data in VRAM
	ret			;ad1f
dibuja_vidas:
	ld de,002c0h		;ad20   ; fila 22, columna 0
	ld hl,(0f3bdh)		;ad23   ; donde empieza la pantalla en la VRAM
	add hl,de			;ad26
	ld a,(0ee11h)		;ad27   ; las vidas
	or 020h		;ad2a   ; la cifra
	call 0004dh		;ad2c   ; BIOS WRTVRM - Writes data in VRAM
	ld de,00020h		;ad2f
	add hl,de			;ad32
	ld a,02bh		;ad33   ; debajo, el kanji con que se cuentan los animales
	call 0004dh		;ad35   ; BIOS WRTVRM - Writes data in VRAM
	ret			;ad38
elige_mandos:
	ld a,(0ee17h)		;ad39   ; con que se empezo: 0 teclado, 1 joystick
	or a			;ad3c
	jr z,elige_teclado		;ad3d   ; se empezo con el espacio: teclado
	ld a,001h		;ad3f   ; el amarillo, joystick 1
	ld (0ee34h),a		;ad41   ; el amarillo: con que se lleva
	ld a,002h		;ad44   ; el azul, joystick 2
	ld (0ee58h),a		;ad46   ; el azul: con que se lleva
	ret			;ad49
elige_teclado:
	ld a,000h		;ad4a   ; el amarillo, los cursores
	ld (0ee34h),a		;ad4c   ; el amarillo: con que se lleva
	ld a,0ffh		;ad4f   ; el azul, las letras
	ld (0ee58h),a		;ad51   ; el azul: con que se lleva
	ret			;ad54
pon_sprites:
	ld a,000h		;ad55
	call 00087h		;ad57   ; BIOS CALATR - Returns the address of the sprite attribute table | el sprite 0, la cabeza del amarillo
	ld a,0b6h		;ad5a   ; linea 182
	call 0004dh		;ad5c   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ad5f
	ld a,0e8h		;ad60   ; columna 232
	call 0004dh		;ad62   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ad65
	ld a,000h		;ad66   ; el primer dibujo
	call 0004dh		;ad68   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ad6b
	ld a,00bh		;ad6c   ; amarillo claro
	call 0004dh		;ad6e   ; BIOS WRTVRM - Writes data in VRAM
	ld a,001h		;ad71
	call 00087h		;ad73   ; BIOS CALATR - Returns the address of the sprite attribute table | el sprite 1, la del azul
	ld a,000h		;ad76   ; linea 0
	call 0004dh		;ad78   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ad7b
	ld a,010h		;ad7c   ; columna 16
	call 0004dh		;ad7e   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ad81
	ld a,000h		;ad82   ; el primer dibujo
	call 0004dh		;ad84   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ad87
	ld a,005h		;ad88   ; azul claro
	call 0004dh		;ad8a   ; BIOS WRTVRM - Writes data in VRAM
	ret			;ad8d

; ----------------------------------------------------------------------
; DATOS dibujos_marcador: Dos kanji: el de los puntos y el que cuenta
;   animales, para las vidas
;   0xad8e..0xad9e  (16 bytes)
DATA_dibujos_marcador:
	defb 010h,018h,0feh,082h,0f7h,000h,06ch,0aah,0feh,0a8h,0a8h,0a8h,084h,080h,0f7h,000h	; ad8e  ......l.........

; ----------------------------------------------------------------------
; DATOS dibujos_cometa: Cuatro trozos rectos, ocho esquinas, la comida y el
;   poste de la puerta
;   0xad9e..0xae0e  (112 bytes)
DATA_dibujos_cometa:
	defb 0a1h,0a5h,085h,0a1h,0a5h,095h,0a9h,0a5h,0ffh,000h,0dbh,020h,040h,0b6h,000h,0ffh	; ad9e  ........... @...
	defb 0a5h,095h,0a9h,0a5h,085h,0a1h,0a5h,085h,0ffh,000h,06dh,002h,004h,0dbh,000h,0ffh	; adae  ..........m.....
	defb 0a5h,0a4h,0a2h,089h,092h,087h,052h,03fh,03fh,040h,087h,0d0h,088h,0a3h,0f4h,0a9h	; adbe  ......R??@......
	defb 0fch,04ah,0e1h,049h,091h,045h,045h,0a5h,095h,02fh,0c5h,011h,00bh,0e1h,002h,0fch	; adce  .J.I.EE../......
	defb 0a5h,055h,085h,0a3h,009h,0e1h,052h,0fch,0a5h,0eah,0a1h,0cah,090h,087h,048h,03fh	; adde  .U....R.......H?
	defb 03fh,04ah,087h,090h,0cah,0a1h,0aah,0a5h,0fch,012h,0e1h,009h,053h,085h,0a7h,0a5h	; adee  ?J..........S...
	defb 018h,03ch,03ch,03ch,05ah,0e7h,07eh,03ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adfe  .<<<Z.~<........

; ----------------------------------------------------------------------
; DATOS dibujos_barra: Los cinco trozos de la barra del tiempo
;   0xae0e..0xae36  (40 bytes)
DATA_dibujos_barra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; ae0e  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae1e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae2e  ........

; ----------------------------------------------------------------------
; DATOS dibujo_ladrillo: La pared de las escenas
;   0xae36..0xae3e  (8 bytes)
DATA_dibujo_ladrillo:
	defb 03ch,054h,0abh,0d5h,0abh,0b5h,02ah,03ch	; ae36  <T....*<

; ----------------------------------------------------------------------
; DATOS dibujo_choque: El remolino del choque
;   0xae3e..0xae46  (8 bytes)
DATA_dibujo_choque:
	defb 09fh,090h,098h,09fh,0f9h,009h,009h,0f9h	; ae3e  ........

; ----------------------------------------------------------------------
; DATOS colores: Los colores, de ocho en ocho caracteres
;   0xae46..0xae66  (32 bytes)
DATA_colores:
	defb 0f1h,0f1h,000h,000h,01fh,01fh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,000h,000h,000h,000h	; ae46  ................
	defb 0b1h,0b1h,051h,051h,061h,021h,061h,0f1h,010h,061h,000h,000h,000h,000h,000h,000h	; ae56  ..QQa!a..a......

; ----------------------------------------------------------------------
; DATOS dibujos_cabeza: Los ocho sprites de la cabeza
;   0xae66..0xaea6  (64 bytes)
DATA_dibujos_cabeza:
	defb 018h,03ch,07eh,0ffh,0ffh,07eh,03ch,018h,000h,018h,03ch,07eh,07eh,03ch,018h,000h	; ae66  .<~..~<...<~~<..
	defb 000h,000h,018h,03ch,03ch,018h,000h,000h,000h,000h,03ch,03ch,03ch,03ch,000h,000h	; ae76  ...<<.....<<<<..
	defb 000h,07eh,07eh,066h,066h,07eh,07eh,000h,0ffh,0ffh,0c3h,0dbh,0dbh,0c3h,0ffh,0ffh	; ae86  .~~ff~~.........
	defb 07eh,0ffh,0ffh,0e7h,0e7h,0ffh,0ffh,07eh,07eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh	; ae96  ~......~~......~

; ----------------------------------------------------------------------
; DATOS hueco_2: Relleno. No lo lee nadie
;   0xaea6..0xaffe  (344 bytes)
DATA_hueco_2:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aea6  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aeb6  ................
	defb 000h,0ffh,000h,0ffh,000h,0e0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aec6  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h	; aed6  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aee6  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h	; aef6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af06  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af16  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af26  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af36  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af46  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af56  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af66  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af76  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af86  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; af96  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; afa6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; afb6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; afc6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; afd6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; afe6  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aff6  ........

; ----------------------------------------------------------------------
; DATOS cuantas_escenas: 50. La lee el BASIC
;   0xaffe..0xb000  (2 bytes)
DATA_cuantas_escenas:
	defb 032h,000h	; affe

; ----------------------------------------------------------------------
; DATOS tabla_escenas: Donde esta la lista de paredes de cada escena
;   0xb000..0xb064  (100 bytes)
DATA_tabla_escenas:
	defb 064h,0b0h,065h,0b0h,06ah,0b0h,06fh,0b0h,07ch,0b0h,09eh,0b0h,0deh,0b0h,0a7h,0b0h	; b000  d.e.j.o.|.......
	defb 0b4h,0b0h,0c9h,0b0h,089h,0b0h,0f7h,0b0h,00ch,0b1h,02dh,0b1h,056h,0b1h,06bh,0b1h	; b010  ..........-.V.k.
	defb 084h,0b1h,009h,0b2h,06ah,0b2h,02bh,0b3h,09ch,0b3h,032h,0b4h,07bh,0b4h,0e9h,0b3h	; b020  ....j.+...2.{...
	defb 09ch,0b4h,06eh,0b5h,0f3h,0b5h,004h,0b6h,07dh,0b6h,0eeh,0b6h,07bh,0b9h,048h,0b8h	; b030  ..n.....}...{.H.
	defb 089h,0b8h,01ah,0b9h,0c7h,0b7h,06dh,0bah,0dch,0b9h,0e6h,0bah,0a0h,0bbh,0e9h,0bbh	; b040  ......m.........
	defb 032h,0bch,07ch,0bch,05bh,0bch,0adh,0bch,017h,0bbh,03eh,0bdh,0a4h,0beh,045h,0bfh	; b050  2.|.[.....>...E.
	defb 02fh,0beh,0ddh,0b4h	; b060

; ----------------------------------------------------------------------
; DATOS escenas: Las paredes de las 50 escenas: cuatro bytes por pared y un
;   cero al final
;   0xb064..0xbfe6  (3970 bytes)
DATA_escenas:
	defb 000h,008h,00bh,017h,00bh,000h,00fh,004h,00fh,013h,000h,00fh,004h,00fh,013h,005h	; b064  ................
	defb 00bh,00eh,00bh,010h,00bh,01ah,00bh,000h,007h,005h,018h,005h,007h,00bh,018h,00bh	; b074  ................
	defb 007h,012h,018h,012h,000h,009h,005h,016h,005h,016h,006h,016h,00bh,009h,00bh,015h	; b084  ................
	defb 00bh,009h,00ch,009h,011h,00ah,011h,016h,011h,000h,003h,00bh,00eh,00bh,011h,00ch	; b094  ................
	defb 01ch,00ch,000h,008h,002h,008h,015h,010h,002h,010h,015h,017h,002h,017h,015h,000h	; b0a4  ................
	defb 008h,003h,008h,014h,00fh,003h,00fh,014h,016h,003h,016h,014h,009h,00bh,00eh,00bh	; b0b4  ................
	defb 010h,00bh,015h,00bh,000h,005h,004h,015h,004h,01ah,004h,01ah,012h,005h,005h,005h	; b0c4  ................
	defb 012h,00bh,00bh,019h,00bh,006h,012h,015h,012h,000h,006h,003h,01bh,003h,006h,004h	; b0d4  ................
	defb 006h,00eh,00ah,008h,019h,008h,019h,009h,019h,014h,007h,00eh,015h,00eh,004h,014h	; b0e4  ................
	defb 018h,014h,000h,006h,005h,00eh,005h,011h,005h,019h,005h,006h,006h,006h,012h,019h	; b0f4  ................
	defb 006h,019h,012h,007h,012h,018h,012h,000h,006h,005h,019h,005h,006h,006h,006h,00ah	; b104  ................
	defb 010h,006h,010h,012h,019h,006h,019h,00ah,006h,00dh,006h,012h,019h,00dh,019h,012h	; b114  ................
	defb 007h,012h,00fh,012h,011h,012h,018h,012h,000h,005h,004h,01ah,004h,005h,005h,005h	; b124  ................
	defb 013h,01ah,005h,01ah,013h,009h,008h,00eh,008h,011h,008h,016h,008h,009h,009h,009h	; b134  ................
	defb 00fh,016h,009h,016h,00fh,00ah,00fh,015h,00fh,006h,013h,00eh,013h,011h,013h,019h	; b144  ................
	defb 013h,000h,004h,005h,015h,005h,008h,006h,008h,011h,00fh,006h,00fh,011h,015h,006h	; b154  ................
	defb 015h,011h,016h,011h,01bh,011h,000h,006h,003h,01bh,003h,004h,006h,019h,006h,006h	; b164  ................
	defb 009h,01bh,009h,004h,00eh,019h,00eh,006h,011h,01bh,011h,004h,014h,019h,014h,000h	; b174  ................
	defb 012h,003h,018h,003h,01ah,003h,01bh,003h,011h,004h,011h,004h,01ah,004h,01ah,004h	; b184  ................
	defb 010h,005h,010h,005h,019h,005h,019h,005h,00fh,006h,00fh,006h,018h,006h,018h,006h	; b194  ................
	defb 00eh,007h,00eh,007h,017h,007h,017h,007h,00dh,008h,00dh,008h,016h,008h,016h,008h	; b1a4  ................
	defb 00ch,009h,00ch,009h,015h,009h,015h,009h,004h,00ah,004h,00ch,006h,00ah,006h,00ch	; b1b4  ................
	defb 014h,00ah,014h,00ah,007h,00bh,012h,00bh,014h,00ch,014h,00ch,00ch,00dh,00ch,00dh	; b1c4  ................
	defb 015h,00dh,015h,00dh,00dh,00eh,00dh,00eh,016h,00eh,016h,00eh,00eh,00fh,00eh,00fh	; b1d4  ................
	defb 017h,00fh,017h,00fh,00fh,010h,00fh,010h,018h,010h,018h,010h,010h,011h,010h,011h	; b1e4  ................
	defb 019h,011h,019h,011h,011h,012h,011h,012h,01ah,012h,01ah,013h,012h,013h,018h,013h	; b1f4  ................
	defb 01bh,013h,01bh,013h,000h,004h,007h,005h,007h,009h,007h,00ah,007h,00fh,007h,012h	; b204  ................
	defb 007h,015h,007h,015h,007h,01bh,007h,01bh,007h,004h,008h,004h,010h,00ah,008h,00ah	; b214  ................
	defb 010h,00eh,008h,00eh,00ah,016h,008h,016h,008h,01ah,008h,01ah,008h,006h,009h,006h	; b224  ................
	defb 009h,008h,009h,008h,009h,017h,009h,017h,00ah,019h,009h,019h,00ah,007h,00bh,007h	; b234  ................
	defb 00ch,00fh,00bh,011h,00bh,012h,00ch,012h,00fh,017h,00dh,017h,00eh,019h,00dh,019h	; b244  ................
	defb 00eh,016h,00fh,016h,00fh,01ah,00fh,01ah,00fh,00eh,010h,011h,010h,015h,010h,015h	; b254  ................
	defb 010h,01bh,010h,01bh,010h,000h,004h,003h,004h,003h,007h,003h,007h,003h,00ah,003h	; b264  ................
	defb 00ah,003h,00dh,003h,00dh,003h,012h,005h,012h,005h,015h,005h,015h,005h,018h,005h	; b274  ................
	defb 018h,005h,01bh,005h,01bh,005h,004h,006h,004h,006h,007h,006h,007h,006h,00ah,006h	; b284  ................
	defb 00ah,006h,00dh,006h,00dh,006h,012h,008h,012h,008h,015h,008h,015h,008h,018h,008h	; b294  ................
	defb 018h,008h,01bh,008h,01bh,008h,004h,009h,004h,009h,007h,009h,007h,009h,00ah,009h	; b2a4  ................
	defb 00ah,009h,00dh,009h,00dh,009h,012h,00bh,012h,00bh,015h,00bh,015h,00bh,018h,00bh	; b2b4  ................
	defb 018h,00bh,01bh,00bh,01bh,00bh,004h,00ch,004h,00ch,007h,00ch,007h,00ch,00ah,00ch	; b2c4  ................
	defb 00ah,00ch,00dh,00ch,00dh,00ch,012h,00eh,012h,00eh,015h,00eh,015h,00eh,018h,00eh	; b2d4  ................
	defb 018h,00eh,01bh,00eh,01bh,00eh,004h,00fh,004h,00fh,007h,00fh,007h,00fh,00ah,00fh	; b2e4  ................
	defb 00ah,00fh,00dh,00fh,00dh,00fh,012h,011h,012h,011h,015h,011h,015h,011h,018h,011h	; b2f4  ................
	defb 018h,011h,01bh,011h,01bh,011h,004h,012h,004h,012h,007h,012h,007h,012h,00ah,012h	; b304  ................
	defb 00ah,012h,00dh,012h,00dh,012h,012h,014h,012h,014h,015h,014h,015h,014h,018h,014h	; b314  ................
	defb 018h,014h,01bh,014h,01bh,014h,000h,006h,004h,008h,004h,00ch,004h,00fh,004h,013h	; b324  ................
	defb 004h,017h,004h,005h,005h,005h,00ah,009h,005h,009h,00ah,00ch,005h,00ch,00ah,013h	; b334  ................
	defb 005h,013h,00ah,010h,006h,010h,006h,00dh,007h,00eh,007h,014h,007h,016h,007h,007h	; b344  ................
	defb 008h,007h,008h,010h,008h,010h,008h,00dh,00ah,00fh,00ah,014h,00ah,017h,00ah,005h	; b354  ................
	defb 00eh,009h,00eh,00bh,00eh,00fh,00eh,011h,00eh,015h,00eh,017h,00eh,017h,014h,019h	; b364  ................
	defb 00eh,01ah,00eh,007h,00fh,007h,014h,00dh,00fh,00dh,014h,011h,00fh,011h,014h,01bh	; b374  ................
	defb 00fh,01bh,010h,012h,011h,014h,011h,019h,011h,01ah,011h,01ah,013h,01ah,013h,012h	; b384  ................
	defb 014h,015h,014h,01bh,014h,01bh,014h,000h,004h,004h,004h,009h,006h,004h,00bh,004h	; b394  ................
	defb 00dh,004h,00dh,009h,007h,006h,008h,006h,007h,007h,008h,007h,011h,008h,011h,00dh	; b3a4  ................
	defb 013h,008h,019h,008h,01bh,008h,01bh,00dh,005h,00ah,005h,00ah,00ch,00ah,00ch,00ah	; b3b4  ................
	defb 006h,00bh,00bh,00bh,014h,00bh,015h,00bh,014h,00ch,015h,00ch,00ch,00eh,00ch,011h	; b3c4  ................
	defb 012h,00eh,012h,00eh,01ah,00eh,01ah,00eh,013h,00fh,019h,00fh,00bh,011h,00bh,011h	; b3d4  ................
	defb 00dh,011h,00eh,011h,000h,009h,006h,00bh,006h,00dh,006h,011h,006h,007h,007h,008h	; b3e4  ................
	defb 007h,012h,007h,014h,007h,016h,008h,017h,008h,005h,009h,005h,009h,018h,009h,019h	; b3f4  ................
	defb 009h,004h,00ah,004h,00dh,007h,00bh,008h,00bh,01bh,00bh,01bh,00ch,007h,00ch,008h	; b404  ................
	defb 00ch,005h,00eh,005h,00eh,018h,00eh,019h,00eh,016h,00fh,017h,00fh,007h,010h,008h	; b414  ................
	defb 010h,012h,010h,014h,010h,009h,011h,00bh,011h,00dh,011h,011h,011h,000h,004h,003h	; b424  ................
	defb 00eh,003h,011h,003h,01bh,003h,004h,004h,004h,00ah,01bh,004h,01bh,00ah,009h,006h	; b434  ................
	defb 016h,006h,007h,008h,007h,00fh,018h,008h,018h,00fh,00ah,009h,00eh,009h,011h,009h	; b444  ................
	defb 015h,009h,00ah,00ah,00ah,00eh,015h,00ah,015h,00eh,004h,00dh,004h,014h,01bh,00dh	; b454  ................
	defb 01bh,014h,00bh,00eh,00eh,00eh,011h,00eh,014h,00eh,009h,011h,016h,011h,005h,014h	; b464  ................
	defb 00eh,014h,011h,014h,01ah,014h,000h,00eh,002h,00eh,00ah,011h,002h,011h,00ah,003h	; b474  ................
	defb 00ah,00dh,00ah,012h,00ah,01ch,00ah,003h,00dh,00eh,00dh,011h,00dh,01ch,00dh,00eh	; b484  ................
	defb 00eh,00eh,015h,011h,00eh,011h,015h,000h,005h,002h,005h,004h,009h,002h,009h,007h	; b494  ................
	defb 00dh,002h,00dh,00ah,012h,002h,012h,00ah,016h,002h,016h,007h,01ah,002h,01ah,004h	; b4a4  ................
	defb 005h,007h,005h,010h,01ah,007h,01ah,010h,009h,00ah,009h,00dh,016h,00ah,016h,00dh	; b4b4  ................
	defb 00dh,00dh,00dh,015h,012h,00dh,012h,015h,009h,010h,009h,015h,016h,010h,016h,015h	; b4c4  ................
	defb 005h,013h,005h,015h,01ah,013h,01ah,015h,000h,00eh,002h,011h,002h,00bh,003h,00ch	; b4d4  ................
	defb 003h,013h,003h,014h,003h,008h,004h,009h,004h,016h,004h,017h,004h,006h,005h,006h	; b4e4  ................
	defb 005h,00fh,005h,010h,005h,019h,005h,019h,005h,004h,007h,004h,008h,00fh,007h,010h	; b4f4  ................
	defb 007h,013h,007h,014h,007h,016h,007h,017h,007h,01bh,007h,01bh,008h,008h,009h,017h	; b504  ................
	defb 009h,003h,00ah,003h,00dh,01ch,00ah,01ch,00dh,00fh,00bh,010h,00bh,00bh,00dh,00dh	; b514  ................
	defb 00dh,00fh,00dh,010h,00dh,012h,00dh,014h,00dh,004h,00fh,004h,010h,00ah,00fh,00ch	; b524  ................
	defb 00fh,00fh,00fh,010h,00fh,013h,00fh,015h,00fh,01bh,00fh,01bh,010h,009h,011h,00bh	; b534  ................
	defb 011h,00fh,011h,010h,011h,014h,011h,016h,011h,006h,012h,006h,012h,019h,012h,019h	; b544  ................
	defb 012h,008h,013h,009h,013h,00fh,013h,010h,013h,016h,013h,017h,013h,00bh,014h,00ch	; b554  ................
	defb 014h,013h,014h,014h,014h,00eh,015h,011h,015h,000h,003h,003h,006h,003h,008h,003h	; b564  ................
	defb 00bh,003h,00dh,003h,00dh,009h,011h,003h,011h,009h,013h,003h,016h,003h,018h,003h	; b574  ................
	defb 01ch,003h,003h,004h,003h,009h,00bh,004h,00bh,007h,00fh,004h,00fh,006h,013h,004h	; b584  ................
	defb 013h,009h,01ah,004h,01ah,009h,008h,005h,008h,009h,015h,006h,016h,006h,004h,009h	; b594  ................
	defb 006h,009h,009h,009h,00bh,009h,014h,009h,016h,009h,005h,00eh,005h,014h,009h,00eh	; b5a4  ................
	defb 00ch,00eh,00eh,00eh,00eh,014h,012h,00eh,012h,014h,014h,00eh,017h,00eh,019h,00eh	; b5b4  ................
	defb 01ch,00eh,00ch,00fh,00ch,014h,017h,00fh,017h,012h,01ch,00fh,01ch,014h,014h,010h	; b5c4  ................
	defb 014h,014h,009h,011h,00ah,011h,010h,011h,010h,013h,003h,014h,004h,014h,006h,014h	; b5d4  ................
	defb 007h,014h,009h,014h,00bh,014h,015h,014h,017h,014h,019h,014h,01bh,014h,000h,00fh	; b5e4  ................
	defb 002h,00fh,00ah,011h,00bh,01ch,00bh,003h,00ch,00eh,00ch,010h,00dh,010h,015h,000h	; b5f4  ................
	defb 003h,002h,005h,002h,007h,002h,009h,002h,00bh,002h,00dh,002h,005h,004h,007h,004h	; b604  ................
	defb 009h,004h,00bh,004h,003h,006h,005h,006h,007h,006h,009h,006h,00bh,006h,00dh,006h	; b614  ................
	defb 005h,008h,007h,008h,009h,008h,00bh,008h,003h,00ah,005h,00ah,007h,00ah,009h,00ah	; b624  ................
	defb 00bh,00ah,00dh,00ah,014h,00bh,016h,00bh,018h,00bh,01ah,00bh,005h,00ch,007h,00ch	; b634  ................
	defb 009h,00ch,00bh,00ch,012h,00dh,014h,00dh,016h,00dh,018h,00dh,01ah,00dh,01ch,00dh	; b644  ................
	defb 014h,00fh,016h,00fh,018h,00fh,01ah,00fh,012h,011h,014h,011h,016h,011h,018h,011h	; b654  ................
	defb 01ah,011h,01ch,011h,014h,013h,016h,013h,018h,013h,01ah,013h,012h,015h,014h,015h	; b664  ................
	defb 016h,015h,018h,015h,01ah,015h,01ch,015h,000h,013h,003h,017h,003h,012h,004h,012h	; b674  ................
	defb 004h,018h,004h,018h,005h,011h,005h,011h,009h,019h,006h,01ah,006h,004h,007h,007h	; b684  ................
	defb 007h,009h,007h,00ch,007h,01bh,007h,01bh,009h,005h,009h,008h,009h,00bh,009h,00eh	; b694  ................
	defb 009h,013h,009h,014h,009h,017h,009h,018h,009h,013h,00ah,014h,00ah,017h,00ah,018h	; b6a4  ................
	defb 00ah,007h,00dh,008h,00dh,00bh,00dh,00ch,00dh,004h,00eh,004h,010h,007h,00eh,008h	; b6b4  ................
	defb 00eh,00bh,00eh,00ch,00eh,00eh,00eh,00eh,012h,011h,00eh,014h,00eh,017h,00eh,01ah	; b6c4  ................
	defb 00eh,013h,010h,016h,010h,018h,010h,01bh,010h,005h,011h,006h,011h,007h,012h,007h	; b6d4  ................
	defb 013h,00dh,013h,00dh,013h,008h,014h,00ch,014h,000h,006h,002h,008h,002h,00bh,002h	; b6e4  ................
	defb 00fh,002h,012h,002h,016h,002h,018h,002h,019h,002h,01bh,002h,01ch,002h,005h,004h	; b6f4  ................
	defb 008h,004h,00ah,004h,00bh,004h,011h,004h,012h,004h,018h,004h,019h,004h,01bh,004h	; b704  ................
	defb 01ch,004h,004h,006h,005h,006h,007h,006h,008h,006h,00bh,006h,00eh,006h,011h,006h	; b714  ................
	defb 012h,006h,018h,006h,019h,006h,01bh,006h,01ch,006h,003h,008h,008h,008h,00eh,008h	; b724  ................
	defb 00fh,008h,011h,008h,012h,008h,018h,008h,019h,008h,01bh,008h,01ch,008h,002h,00ah	; b734  ................
	defb 003h,00ah,007h,00ah,008h,00ah,00ah,00ah,00eh,00ah,012h,00ah,016h,00ah,018h,00ah	; b744  ................
	defb 019h,00ah,01bh,00ah,01ch,00ah,003h,00dh,004h,00dh,006h,00dh,007h,00dh,009h,00dh	; b754  ................
	defb 00dh,00dh,011h,00dh,015h,00dh,017h,00dh,018h,00dh,01ch,00dh,01dh,00dh,003h,00fh	; b764  ................
	defb 004h,00fh,006h,00fh,007h,00fh,00dh,00fh,00eh,00fh,010h,00fh,011h,00fh,017h,00fh	; b774  ................
	defb 01ch,00fh,003h,011h,004h,011h,006h,011h,007h,011h,00dh,011h,00eh,011h,011h,011h	; b784  ................
	defb 014h,011h,017h,011h,018h,011h,01ah,011h,01bh,011h,003h,013h,004h,013h,006h,013h	; b794  ................
	defb 007h,013h,00dh,013h,00eh,013h,014h,013h,015h,013h,017h,013h,01ah,013h,003h,015h	; b7a4  ................
	defb 004h,015h,006h,015h,007h,015h,009h,015h,00dh,015h,010h,015h,014h,015h,017h,015h	; b7b4  ................
	defb 019h,015h,000h,019h,002h,019h,002h,004h,004h,008h,004h,011h,004h,011h,008h,017h	; b7c4  ................
	defb 004h,017h,004h,01bh,004h,01bh,004h,012h,005h,012h,007h,005h,006h,010h,006h,013h	; b7d4  ................
	defb 006h,013h,006h,016h,006h,016h,006h,01ch,006h,01ch,006h,004h,008h,008h,008h,016h	; b7e4  ................
	defb 008h,016h,008h,019h,008h,019h,008h,01ch,008h,01ch,008h,017h,00ah,018h,00ah,01ah	; b7f4  ................
	defb 00ah,01bh,00ah,004h,00dh,005h,00dh,007h,00dh,008h,00dh,003h,00fh,003h,00fh,006h	; b804  ................
	defb 00fh,006h,00fh,009h,00fh,009h,00fh,00eh,00fh,00eh,013h,017h,00fh,01bh,00fh,00dh	; b814  ................
	defb 010h,00dh,012h,003h,011h,003h,011h,009h,011h,009h,011h,00ch,011h,00ch,011h,00fh	; b824  ................
	defb 011h,01ah,011h,004h,013h,004h,013h,008h,013h,008h,013h,017h,013h,01bh,013h,006h	; b834  ................
	defb 015h,006h,015h,000h,003h,003h,00dh,003h,011h,003h,01bh,003h,00dh,004h,00dh,011h	; b844  ................
	defb 01bh,004h,01bh,011h,004h,006h,00ah,006h,012h,006h,018h,006h,004h,007h,004h,014h	; b854  ................
	defb 00ah,007h,00ah,00eh,012h,007h,012h,014h,018h,007h,018h,00eh,007h,009h,007h,011h	; b864  ................
	defb 015h,009h,015h,011h,008h,011h,00ch,011h,016h,011h,01ah,011h,005h,014h,00eh,014h	; b874  ................
	defb 013h,014h,01ch,014h,000h,004h,002h,004h,008h,006h,002h,006h,008h,008h,002h,008h	; b884  ................
	defb 008h,00ah,002h,00ah,008h,00ch,002h,00ch,008h,00eh,002h,00eh,008h,011h,002h,011h	; b894  ................
	defb 005h,013h,002h,013h,005h,015h,002h,015h,005h,017h,002h,017h,005h,019h,002h,019h	; b8a4  ................
	defb 005h,01bh,002h,01bh,005h,011h,007h,011h,00dh,013h,007h,013h,00dh,015h,007h,015h	; b8b4  ................
	defb 00dh,017h,007h,017h,00dh,019h,007h,019h,00dh,01bh,007h,01bh,00dh,004h,00ah,004h	; b8c4  ................
	defb 010h,006h,00ah,006h,010h,008h,00ah,008h,010h,00ah,00ah,00ah,010h,00ch,00ah,00ch	; b8d4  ................
	defb 010h,00eh,00ah,00eh,010h,011h,00fh,011h,015h,013h,00fh,013h,015h,015h,00fh,015h	; b8e4  ................
	defb 015h,017h,00fh,017h,015h,019h,00fh,019h,015h,01bh,00fh,01bh,015h,004h,012h,004h	; b8f4  ................
	defb 015h,006h,012h,006h,015h,008h,012h,008h,015h,00ah,012h,00ah,015h,00ch,012h,00ch	; b904  ................
	defb 015h,00eh,012h,00eh,015h,000h,004h,003h,004h,004h,016h,003h,016h,004h,007h,005h	; b914  ................
	defb 007h,006h,013h,005h,013h,006h,00ah,007h,00ah,008h,010h,007h,010h,008h,01ah,007h	; b924  ................
	defb 01bh,007h,004h,008h,005h,008h,00dh,009h,00dh,00ah,017h,009h,018h,009h,007h,00ah	; b934  ................
	defb 008h,00ah,014h,00bh,015h,00bh,00ah,00ch,00bh,00ch,012h,00dh,012h,00eh,017h,00dh	; b944  ................
	defb 018h,00dh,007h,00eh,008h,00eh,00fh,00fh,00fh,010h,015h,00fh,015h,010h,01ah,00fh	; b954  ................
	defb 01bh,00fh,004h,010h,005h,010h,00ch,011h,00ch,012h,018h,011h,018h,012h,009h,013h	; b964  ................
	defb 009h,014h,01bh,013h,01bh,014h,000h,005h,004h,008h,004h,00eh,004h,00eh,007h,01ah	; b974  ................
	defb 004h,01ah,007h,008h,005h,008h,007h,00bh,007h,00bh,00ah,00fh,007h,011h,007h,014h	; b984  ................
	defb 007h,014h,00ah,017h,007h,019h,007h,005h,00ah,005h,00dh,008h,00ah,00ah,00ah,011h	; b994  ................
	defb 00ah,013h,00ah,017h,00ah,01ah,00ah,01ah,00bh,01ah,00dh,006h,00dh,008h,00dh,00bh	; b9a4  ................
	defb 00dh,00eh,00dh,014h,00dh,017h,00dh,00bh,00eh,00bh,010h,014h,00eh,014h,010h,005h	; b9b4  ................
	defb 010h,008h,010h,00eh,010h,011h,010h,017h,010h,017h,013h,005h,011h,005h,013h,011h	; b9c4  ................
	defb 011h,011h,013h,018h,013h,01ah,013h,000h,004h,003h,004h,003h,00ah,003h,00ah,003h	; b9d4  ................
	defb 005h,004h,005h,004h,00bh,004h,00bh,004h,006h,005h,006h,005h,00ch,005h,00ch,005h	; b9e4  ................
	defb 007h,006h,007h,006h,00dh,006h,00dh,006h,008h,007h,008h,007h,00eh,007h,00eh,007h	; b9f4  ................
	defb 009h,008h,009h,008h,00fh,008h,00fh,008h,00ah,009h,00ah,009h,010h,009h,010h,009h	; ba04  ................
	defb 00bh,00ah,00bh,00ah,011h,00ah,011h,00ah,00ch,00bh,00ch,00bh,012h,00bh,012h,00bh	; ba14  ................
	defb 00dh,00ch,00dh,00ch,013h,00ch,013h,00ch,00eh,00dh,00eh,00dh,014h,00dh,014h,00dh	; ba24  ................
	defb 00fh,00eh,00fh,00eh,015h,00eh,015h,00eh,010h,00fh,010h,00fh,016h,00fh,016h,00fh	; ba34  ................
	defb 011h,010h,011h,010h,017h,010h,017h,010h,012h,011h,012h,011h,018h,011h,018h,011h	; ba44  ................
	defb 013h,012h,013h,012h,019h,012h,019h,012h,014h,013h,014h,013h,01ah,013h,01ah,013h	; ba54  ................
	defb 015h,014h,015h,014h,01bh,014h,01bh,014h,000h,007h,003h,007h,003h,008h,004h,008h	; ba64  ................
	defb 004h,017h,004h,017h,004h,009h,005h,009h,005h,016h,005h,016h,005h,00ah,006h,00ah	; ba74  ................
	defb 006h,015h,006h,015h,006h,00bh,007h,00bh,007h,014h,007h,014h,007h,00ch,008h,00ch	; ba84  ................
	defb 008h,013h,008h,013h,008h,00dh,009h,00dh,009h,012h,009h,012h,009h,011h,00ah,011h	; ba94  ................
	defb 00ah,005h,00bh,00eh,00bh,011h,00ch,01ah,00ch,00eh,00dh,00eh,00dh,00dh,00eh,00dh	; baa4  ................
	defb 00eh,012h,00eh,012h,00eh,00ch,00fh,00ch,00fh,013h,00fh,013h,00fh,00bh,010h,00bh	; bab4  ................
	defb 010h,014h,010h,014h,010h,00ah,011h,00ah,011h,015h,011h,015h,011h,009h,012h,009h	; bac4  ................
	defb 012h,016h,012h,016h,012h,008h,013h,008h,013h,017h,013h,017h,013h,018h,014h,018h	; bad4  ................
	defb 014h,000h,007h,003h,007h,014h,009h,003h,016h,003h,018h,003h,018h,014h,00ah,006h	; bae4  ................
	defb 015h,006h,00ah,008h,00ah,00fh,015h,008h,015h,00fh,00dh,009h,00dh,00eh,00fh,009h	; baf4  ................
	defb 010h,009h,012h,009h,012h,00eh,00fh,00eh,010h,00eh,00ah,011h,015h,011h,009h,014h	; bb04  ................
	defb 016h,014h,000h,00ah,004h,00bh,004h,00fh,004h,010h,004h,014h,004h,015h,004h,008h	; bb14  ................
	defb 005h,008h,006h,00dh,005h,00dh,006h,012h,005h,012h,006h,017h,005h,017h,006h,00ah	; bb24  ................
	defb 007h,00bh,007h,00fh,007h,010h,007h,014h,007h,015h,007h,008h,008h,008h,009h,00dh	; bb34  ................
	defb 008h,00dh,009h,012h,008h,012h,009h,017h,008h,017h,009h,00ah,00ah,00bh,00ah,014h	; bb44  ................
	defb 00ah,015h,00ah,008h,00bh,008h,00ch,017h,00bh,017h,00ch,00ah,00dh,00bh,00dh,014h	; bb54  ................
	defb 00dh,015h,00dh,008h,00eh,008h,00fh,00dh,00eh,00dh,00fh,012h,00eh,012h,00fh,017h	; bb64  ................
	defb 00eh,017h,00fh,00ah,010h,00bh,010h,00fh,010h,010h,010h,014h,010h,015h,010h,008h	; bb74  ................
	defb 011h,008h,012h,00dh,011h,00dh,012h,012h,011h,012h,012h,017h,011h,017h,012h,00ah	; bb84  ................
	defb 013h,00bh,013h,00fh,013h,010h,013h,014h,013h,015h,013h,000h,00bh,002h,00bh,007h	; bb94  ................
	defb 014h,002h,014h,007h,006h,007h,00ah,007h,015h,007h,019h,007h,00eh,008h,00eh,00ah	; bba4  ................
	defb 011h,008h,011h,00ah,006h,00ah,006h,00dh,00ch,00ah,00dh,00ah,012h,00ah,013h,00ah	; bbb4  ................
	defb 019h,00ah,019h,00dh,00ch,00dh,00eh,00dh,011h,00dh,013h,00dh,00eh,00eh,00eh,00fh	; bbc4  ................
	defb 011h,00eh,011h,00fh,006h,010h,00bh,010h,014h,010h,019h,010h,00bh,011h,00bh,015h	; bbd4  ................
	defb 014h,011h,014h,015h,000h,004h,004h,007h,004h,00ch,004h,00fh,004h,014h,004h,017h	; bbe4  ................
	defb 004h,008h,007h,00bh,007h,010h,007h,013h,007h,018h,007h,01bh,007h,004h,00ah,007h	; bbf4  ................
	defb 00ah,00ch,00ah,00fh,00ah,014h,00ah,017h,00ah,008h,00dh,00bh,00dh,010h,00dh,013h	; bc04  ................
	defb 00dh,018h,00dh,01bh,00dh,004h,010h,007h,010h,00ch,010h,00fh,010h,014h,010h,017h	; bc14  ................
	defb 010h,008h,013h,00bh,013h,010h,013h,013h,013h,018h,013h,01bh,013h,000h,005h,004h	; bc24  ................
	defb 01ah,004h,01ah,005h,01ah,00fh,005h,008h,016h,008h,005h,009h,005h,013h,016h,009h	; bc34  ................
	defb 016h,00ch,009h,00bh,00dh,00bh,009h,00ch,009h,00fh,012h,00ch,015h,00ch,00ah,00fh	; bc44  ................
	defb 019h,00fh,006h,013h,01ah,013h,000h,007h,003h,007h,012h,009h,003h,019h,003h,009h	; bc54  ................
	defb 004h,009h,010h,00bh,005h,018h,005h,018h,006h,018h,014h,016h,007h,016h,014h,008h	; bc64  ................
	defb 012h,014h,012h,006h,014h,015h,014h,000h,009h,009h,009h,009h,005h,00ah,008h,00ah	; bc74  ................
	defb 00fh,00ah,00fh,00ah,004h,00bh,004h,00bh,00bh,00bh,00eh,00bh,015h,00bh,015h,00bh	; bc84  ................
	defb 00ah,00ch,00ah,00ch,011h,00ch,014h,00ch,01bh,00ch,01bh,00ch,010h,00dh,010h,00dh	; bc94  ................
	defb 017h,00dh,01ah,00dh,016h,00eh,016h,00eh,000h,00ah,003h,00ah,006h,00dh,003h,00dh	; bca4  ................
	defb 006h,012h,003h,012h,006h,015h,003h,015h,006h,007h,006h,009h,006h,00eh,006h,00eh	; bcb4  ................
	defb 006h,011h,006h,011h,006h,016h,006h,018h,006h,007h,007h,007h,009h,018h,007h,018h	; bcc4  ................
	defb 009h,004h,009h,006h,009h,00ah,009h,00eh,009h,011h,009h,015h,009h,019h,009h,01bh	; bcd4  ................
	defb 009h,004h,00ah,004h,00ah,00eh,00ah,00eh,00ah,011h,00ah,011h,00ah,01bh,00ah,01bh	; bce4  ................
	defb 00ah,004h,00dh,004h,00eh,00eh,00dh,00eh,00eh,011h,00dh,011h,00eh,01bh,00dh,01bh	; bcf4  ................
	defb 00eh,005h,00eh,007h,00eh,00ah,00eh,00dh,00eh,012h,00eh,015h,00eh,018h,00eh,01ah	; bd04  ................
	defb 00eh,007h,00fh,007h,011h,018h,00fh,018h,011h,008h,011h,00ah,011h,00dh,011h,00eh	; bd14  ................
	defb 011h,011h,011h,012h,011h,015h,011h,017h,011h,00ah,012h,00ah,014h,00dh,012h,00dh	; bd24  ................
	defb 014h,012h,012h,012h,014h,015h,012h,015h,014h,000h,004h,003h,007h,003h,009h,003h	; bd34  ................
	defb 00ch,003h,00eh,003h,011h,003h,013h,003h,016h,003h,018h,003h,01bh,003h,004h,004h	; bd44  ................
	defb 004h,004h,007h,004h,007h,004h,009h,004h,009h,004h,00ch,004h,00ch,004h,00eh,004h	; bd54  ................
	defb 00eh,004h,011h,004h,011h,004h,013h,004h,013h,004h,016h,004h,016h,004h,018h,004h	; bd64  ................
	defb 018h,004h,01bh,004h,01bh,004h,004h,007h,005h,007h,00bh,007h,00ch,007h,013h,007h	; bd74  ................
	defb 014h,007h,01ah,007h,01bh,007h,004h,008h,004h,00ah,00ch,008h,00ch,00ah,013h,008h	; bd84  ................
	defb 013h,00ah,01bh,008h,01bh,00ah,00eh,009h,00eh,00ah,011h,009h,011h,00ah,005h,00ah	; bd94  ................
	defb 005h,00ah,00bh,00ah,00bh,00ah,00fh,00ah,010h,00ah,014h,00ah,014h,00ah,01ah,00ah	; bda4  ................
	defb 01ah,00ah,004h,00dh,005h,00dh,00bh,00dh,00ch,00dh,00eh,00dh,011h,00dh,013h,00dh	; bdb4  ................
	defb 014h,00dh,01ah,00dh,01bh,00dh,004h,00eh,004h,010h,00ch,00eh,00ch,010h,00eh,00eh	; bdc4  ................
	defb 00eh,00eh,011h,00eh,011h,00eh,013h,00eh,013h,010h,01bh,00eh,01bh,010h,005h,010h	; bdd4  ................
	defb 005h,010h,00bh,010h,00bh,010h,014h,010h,014h,010h,01ah,010h,01ah,010h,004h,013h	; bde4  ................
	defb 004h,014h,007h,013h,007h,014h,009h,013h,009h,014h,00ch,013h,00ch,014h,00eh,013h	; bdf4  ................
	defb 00eh,014h,011h,013h,011h,014h,013h,013h,013h,014h,016h,013h,016h,014h,018h,013h	; be04  ................
	defb 018h,014h,01bh,013h,01bh,014h,005h,014h,006h,014h,00ah,014h,00bh,014h,00fh,014h	; be14  ................
	defb 010h,014h,014h,014h,015h,014h,019h,014h,01ah,014h,000h,004h,003h,004h,00ah,00bh	; be24  ................
	defb 003h,00dh,003h,012h,003h,01bh,003h,00ah,004h,00ah,005h,00eh,004h,00eh,005h,011h	; be34  ................
	defb 004h,011h,006h,019h,004h,019h,00ah,009h,006h,009h,00ah,00fh,006h,00fh,00ah,012h	; be44  ................
	defb 007h,014h,007h,00bh,008h,00dh,008h,015h,008h,015h,009h,005h,00ah,008h,00ah,011h	; be54  ................
	defb 00ah,014h,00ah,004h,00dh,008h,00dh,00ah,00dh,00ch,00dh,00eh,00dh,00eh,014h,013h	; be64  ................
	defb 00dh,013h,014h,015h,00dh,01ah,00dh,004h,00eh,004h,014h,00bh,00eh,00bh,014h,015h	; be74  ................
	defb 00eh,015h,014h,010h,00fh,010h,010h,005h,011h,007h,011h,011h,011h,011h,012h,016h	; be84  ................
	defb 011h,019h,011h,00ah,014h,00ah,014h,00ch,014h,00ch,014h,016h,014h,01ah,014h,000h	; be94  ................
	defb 004h,003h,005h,003h,01ah,003h,01bh,003h,006h,004h,007h,004h,018h,004h,019h,004h	; bea4  ................
	defb 008h,005h,009h,005h,016h,005h,017h,005h,00ah,006h,00bh,006h,014h,006h,015h,006h	; beb4  ................
	defb 00ch,007h,00dh,007h,012h,007h,013h,007h,011h,008h,011h,008h,004h,009h,005h,009h	; bec4  ................
	defb 00eh,009h,00eh,009h,01ah,009h,01bh,009h,006h,00ah,007h,00ah,00ch,00ah,00dh,00ah	; bed4  ................
	defb 012h,00ah,013h,00ah,018h,00ah,019h,00ah,008h,00bh,008h,00bh,014h,00bh,014h,00bh	; bee4  ................
	defb 00bh,00ch,00bh,00ch,017h,00ch,017h,00ch,006h,00dh,007h,00dh,00ch,00dh,00dh,00dh	; bef4  ................
	defb 012h,00dh,013h,00dh,018h,00dh,019h,00dh,004h,00eh,005h,00eh,011h,00eh,011h,00eh	; bf04  ................
	defb 01ah,00eh,01bh,00eh,00eh,00fh,00eh,00fh,00ch,010h,00dh,010h,012h,010h,013h,010h	; bf14  ................
	defb 00ah,011h,00bh,011h,014h,011h,015h,011h,008h,012h,009h,012h,016h,012h,017h,012h	; bf24  ................
	defb 006h,013h,007h,013h,018h,013h,019h,013h,004h,014h,005h,014h,01ah,014h,01bh,014h	; bf34  ................
	defb 000h,006h,002h,00ch,002h,009h,003h,009h,007h,012h,004h,012h,00ah,01ah,004h,01ah	; bf44  ................
	defb 00ah,013h,006h,019h,006h,008h,007h,008h,007h,00ah,007h,00ah,007h,007h,008h,007h	; bf54  ................
	defb 008h,00bh,008h,00bh,008h,014h,008h,014h,008h,006h,009h,006h,009h,00ch,009h,00ch	; bf64  ................
	defb 009h,018h,009h,018h,009h,008h,00ah,008h,00ah,014h,00ah,014h,00ah,016h,00ah,016h	; bf74  ................
	defb 00ah,005h,00bh,005h,00bh,007h,00bh,007h,00bh,00ah,00bh,00ah,00bh,00dh,00bh,00dh	; bf84  ................
	defb 00bh,012h,00ch,012h,00ch,015h,00ch,015h,00ch,018h,00ch,018h,00ch,01ah,00ch,01ah	; bf94  ................
	defb 00ch,005h,00dh,005h,013h,009h,00dh,009h,00dh,00bh,00dh,00bh,00dh,00dh,00dh,00dh	; bfa4  ................
	defb 013h,017h,00dh,017h,00dh,007h,00eh,007h,00eh,013h,00eh,013h,00eh,019h,00eh,019h	; bfb4  ................
	defb 00eh,00bh,00fh,00bh,00fh,014h,00fh,014h,00fh,018h,00fh,018h,00fh,015h,010h,017h	; bfc4  ................
	defb 010h,006h,011h,00ch,011h,016h,011h,016h,015h,013h,015h,015h,015h,017h,015h,019h	; bfd4  ................
	defb 015h,000h	; bfe4

; ----------------------------------------------------------------------
; DATOS resto: Los 16 bytes anteriores, repetidos, y diez de la escena 48. No
;   los lee nadie
;   0xbfe6..0xc000  (26 bytes)
DATA_resto:
	defb 011h,00ch,011h,016h,011h,016h,015h,013h,015h,015h,015h,017h,015h,019h,015h,000h	; bfe6  ................
	defb 00ch,018h,00ch,01ah,00ch,01ah,00ch,005h,00dh,005h	; bff6  ..........
