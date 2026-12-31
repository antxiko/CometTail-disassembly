#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Comet Tail'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/CometTail-disassembly'
SHA1 = 'a054ddeaf471212764cc596bcbd30e94b10e6c28'
TAM = 16384
CODIGO = 3137
DATOS = 13247
RUTINAS = 142
INSTRUCCIONES = 1489
COMENTARIOS = 838


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Comet Tail</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Comet Tail</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Comet Tail - desensamblado comentado',
        'claim': 'Dos cometas que no pueden tocarse la cola, <b>50 escenas</b> y <b>una contrase&ntilde;a</b> para ir a '
                 'cualquiera. Est&aacute; <b>escrita en las paredes</b> de una de ellas. Tambi&eacute;n lleva dentro unos '
                 '<b>cr&eacute;ditos que no salen nunca</b>.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'escrito por <b>H. Nagahara</b>',
                  'm&uacute;sica de <b>M. Okuma</b> e <b>Y. Takano</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Volcado <b>a054ddea...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Comet Tail - commented disassembly',
        'claim': "Two comets that mustn't touch a tail, <b>50 scenes</b> and <b>a password</b> for going to any of them. It is "
                 '<b>written in the walls</b> of one. It also carries <b>credits that never appear</b>.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'written by <b>H. Nagahara</b>',
                  'music by <b>M. Okuma</b> and <b>Y. Takano</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Dump <b>a054ddea...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the tail, the door and the keys',
   'la cola, la puerta y los mandos'),
  ('THE-SCENES.html',
   'LAS-ESCENAS.html',
   'The scenes',
   'Las escenas',
   'all 50, drawn from the ROM',
   'las 50, dibujadas desde la ROM'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'three tunes and four noises, in MP3',
   'tres m&uacute;sicas y cuatro ruidos, en MP3'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says', 'todo lo que dice, traducido')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the password, the hidden credits and a typo',
   'la contrase&ntilde;a, los cr&eacute;ditos escondidos y una errata'),
  ('THE-MACHINE.html',
   'LA-MAQUINA.html',
   'How the machine plays',
   'C&oacute;mo juega la m&aacute;quina',
   'how the other comet decides',
   'c&oacute;mo decide el otro cometa')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'
