#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'La Diosa de Cozumel'
EDITOR = 'Dinamic'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/LaDiosaDeCozumel-disassembly'
SHA1 = '6d293e2f15a0d721f2b58f51604f3571109f7e54'
TAM = 112597
CODIGO = 8238
DATOS = 104359
RUTINAS = 646
INSTRUCCIONES = 4210
COMENTARIOS = 1748


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>La Diosa de Cozumel</em> es un juego de Aventuras AD y Dinamic de 1990 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>La Diosa de Cozumel</em> is a 1990 Aventuras AD / Dinamic game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'La Diosa de Cozumel - desensamblado comentado',
        'claim': 'Un n&aacute;ufrago, una isla del Caribe y una diosa maya que no quiere que te vayas. Aqu&iacute; est&aacute; '
                 '<b>el mapa de las dos partes para moverse por &eacute;l</b>, con sus 50 pantallas y sus textos, y <b>la '
                 'soluci&oacute;n entera</b>. Y un hallazgo: <b>la segunda cinta no se pod&iacute;a acabar</b>, porque lleva dos '
                 'cifras cambiadas de sitio.',
        'ficha': ['Aventuras AD / Dinamic - <b>1990</b>',
                  'direcci&oacute;n de <b>A. Samudio</b>',
                  'programa de <b>T. Gilberts</b>',
                  'gr&aacute;ficos de <b>C. Marqu&eacute;s</b> y <b>J. Darder</b>',
                  'dibujos de <b>F. Carri&oacute;n</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 partes</b>',
                  'Volcado <b>6d293e2f...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada pantalla la dibuja <b>el propio juego</b>, ejecutado '
                 'en un emulador nuestro, llev&aacute;ndolo a cada localidad.'},
 'en': {'titulo': 'La Diosa de Cozumel - commented disassembly',
        'claim': 'A castaway, a Caribbean island and a Mayan goddess who does not want you to leave. Here is <b>a map of both '
                 'parts to move around</b>, with its 50 screens and their texts translated, and <b>the whole solution</b>. And a '
                 'discovery: <b>the second tape could not be finished</b>, because two of its digits are swapped.',
        'ficha': ['Aventuras AD / Dinamic - <b>1990</b>',
                  'directed by <b>A. Samudio</b>',
                  'program by <b>T. Gilberts</b>',
                  'graphics by <b>C. Marqu&eacute;s</b> and <b>J. Darder</b>',
                  'drawings by <b>F. Carri&oacute;n</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 parts</b>',
                  'Dump <b>6d293e2f...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every screen is drawn by <b>the game itself</b>, '
                 'run on an emulator of ours and taken to each place.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how to talk to it, the points and what you can carry',
   'c&oacute;mo se le habla, los puntos y lo que se puede llevar'),
  ('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'both parts, step by step',
   'las dos partes, paso a paso')],
 [('THE-BROKEN-TAPE.html',
   'LA-CINTA-ROTA.html',
   'The broken tape',
   'La cinta rota',
   'the two swapped digits that keep you from finishing it',
   'las dos cifras cambiadas que no dejan acabarla'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the four deadly necklaces, the open sesame and the credits',
   'los cuatro collares malos, el &aacute;brete s&eacute;samo y los cr&eacute;ditos')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'DAAD version 2, where the whole game is a table',
   'DAAD versi&oacute;n 2, donde todo el juego es una tabla')]]

VIEJAS = {}

LOGOTIPO = 'carga_a.png'
