# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `cozumel_a.tsx` (61.700 bytes, sha1 `6d293e2f15a0d721f2b58f51604f3571109f7e54`) y `cozumel_b.tsx` (61.276 bytes, sha1 `771e92bcf1d4ba113e46980019beb06b6bca118c`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego, con las dos soluciones (necesitan gcc y una BIOS de MSX)
    make imagenes     # las pantallas (necesita PIL)
    make gif          # las escenas
    make web          # las páginas, con Jekyll

`make verify` reensambla los dieciséis listados, monta con ellos las dos caras y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los dieciséis listados | 112.597 |
| de ellos, código | 8.238 |
| y datos | 104.359 |
| instrucciones | 4.210 |
| instrucciones comentadas | 1.748 (41,5 %) |
| rutinas y etiquetas | 646 |

Quedan once bytes sueltos en los dibujos que no se ha visto que use nadie. No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `interprete.asm` | el programa: el intérprete DAAD, igual en las dos caras |
| `aventura_a.asm`, `aventura_b.asm` | cada parte: vocabulario, textos, conexiones, objetos y órdenes, **con todo escrito al lado** |
| `dibujos_a.asm`, `dibujos_b.asm` | los dibujos, orden a orden |
| `portada_a.asm`, `portada_b.asm` | las pantallas de carga |
| `ranuras.asm` | busca dónde está la RAM |
| `sube_datos_a0.asm`, `sube_datos_a1.asm`, `sube_dibujos_a.asm`, `sube_resto_a.asm` y los tres de la segunda cara | llevan cada fichero a su sitio; `sube_resto_b.asm` lleva dentro [la dirección equivocada](LA-CINTA-ROTA.html) |
| `repetido_a.asm` | 1.232 bytes de la base de datos que van dos veces en la primera cinta, y no se usan |

| En `interprete.asm` | |
|---|---|
| `proceso_0` (0xB116) | ejecutar el proceso 0, que es el juego entero |
| `fila_siguiente` (0xB129) | la fila siguiente de un proceso |
| `orden_siguiente` (0xB165) | ejecutar una orden |
| `peso_de_objeto` (0xB8B8) | lo que pesa un objeto, con lo de dentro |
| `uno_de_la_lista` (0xBA54) | listar objetos |
| `busca_palabra` (0xBC71) | buscar una palabra |
| `pide_linea` (0xC006) | pedir una línea |
| `pinta_dibujo` (0xC29A) | pintar un dibujo |
| `recorre_dibujo` (0xC300) | recorrer sus órdenes |
| `pulsa_una_tecla` (0xC83B) | pulsa una tecla |
| `lee_tecla` (0xC859) | esperar una tecla |
| `pon_ventana` (0xC893) | cambiar de ventana |
| `escribe_letra` (0xC955) | escribir una letra |
| `letra_suelta` (0xC980) | no partir las palabras |
| `cuenta_lineas` (0xCA1A) | el (mas...) |

## Cómo está hecho

- **El programa no sabe nada de Cozumel.** Es DAAD, el sistema con que Aventuras AD hacía sus juegos para varios ordenadores. Lee una base de datos y la obedece.
- **Es la versión 2 de DAAD.** En la primera, el turno, la descripción de cada sitio y las cuentas atrás estaban en el programa. Aquí están en una tabla de la base de datos, y cada aventura puede cambiarlos. Por eso esta tiene puntos y turnos arriba, y se pueden quitar los dibujos.
- **La lógica son tablas**: 625 filas en la primera parte y 675 en la segunda.
- **Los textos van comprimidos**, con los bits al revés: en la cinta no se lee nada.
- **Los dibujos son instrucciones**, no imágenes: punto, línea, rellenar, color, y llamar a otro dibujo. Hay 30 en la primera parte y 33 en la segunda.

![una pantalla dibujándose](../imagenes/se_dibuja.gif)

- **Las dos partes llevan los mismos 51 objetos.** A los que no tocan en una se les borra el nombre.
- **Las pantallas de carga vienen del Spectrum**: se copian a la dirección que tenían allí, y desde ahí se pasan al MSX con las cuentas hechas para aquella (0x8831).
- **No hay sonido.**
