# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `cozumel_a.tsx` (61,700 bytes, sha1 `6d293e2f15a0d721f2b58f51604f3571109f7e54`) and `cozumel_b.tsx` (61,276 bytes, sha1 `771e92bcf1d4ba113e46980019beb06b6bca118c`):

    make              # trace, listings, the tapes assembled byte for byte, and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game, with both solutions (they need gcc and an MSX BIOS)
    make imagenes     # the screens (needs PIL)
    make gif          # the scenes
    make web          # the pages, with Jekyll

`make verify` reassembles the sixteen listings, builds both sides from them and compares them in full with the originals.

## The figures

| | |
|---|---|
| bytes in the sixteen listings | 112,597 |
| of which, code | 8,238 |
| and data | 104,359 |
| instructions | 4,210 |
| commented instructions | 1,748 (41.5%) |
| routines and labels | 646 |

Eleven stray bytes are left in the pictures that nobody has been seen to use. It has not been tested on a real MSX. The comments in the listings are in Spanish.

## The listings

| | What it is |
|---|---|
| `interprete.asm` | the program: the DAAD interpreter, the same on both sides |
| `aventura_a.asm`, `aventura_b.asm` | each part: vocabulary, texts, connections, objects and orders, **with everything written alongside** |
| `dibujos_a.asm`, `dibujos_b.asm` | the pictures, order by order |
| `portada_a.asm`, `portada_b.asm` | the loading screens |
| `ranuras.asm` | finds where the RAM is |
| `sube_datos_a0.asm`, `sube_datos_a1.asm`, `sube_dibujos_a.asm`, `sube_resto_a.asm` and the three of the second side | take each file to its place; `sube_resto_b.asm` holds [the wrong address](THE-BROKEN-TAPE.html) |
| `repetido_a.asm` | 1,232 bytes of the database that come twice on the first tape, and are not used |

| In `interprete.asm` | |
|---|---|
| `proceso_0` (0xB116) | running process 0, which is the whole game |
| `fila_siguiente` (0xB129) | the next row of a process |
| `orden_siguiente` (0xB165) | running an order |
| `peso_de_objeto` (0xB8B8) | what an object weighs, with its contents |
| `uno_de_la_lista` (0xBA54) | listing objects |
| `busca_palabra` (0xBC71) | looking up a word |
| `pide_linea` (0xC006) | asking for a line |
| `pinta_dibujo` (0xC29A) | painting a picture |
| `recorre_dibujo` (0xC300) | going through its orders |
| `pulsa_una_tecla` (0xC83B) | press a key |
| `lee_tecla` (0xC859) | waiting for a key |
| `pon_ventana` (0xC893) | changing window |
| `escribe_letra` (0xC955) | writing a letter |
| `letra_suelta` (0xC980) | keeping words whole |
| `cuenta_lineas` (0xCA1A) | the (mas...), more |

## How it is made

- **The program knows nothing about Cozumel.** It is DAAD, the system Aventuras AD used to make its games for several computers. It reads a database and obeys it.
- **It is version 2 of DAAD.** In the first, the turn, the description of each place and the countdowns were in the program. Here they are in a table of the database, and each adventure can change them. That is why this one has points and turns at the top, and lets you turn the pictures off.
- **The logic is tables**: 625 rows in part one and 675 in part two.
- **The texts are compressed**, with their bits inverted: nothing on the tape can be read.
- **The pictures are instructions**, not images: point, line, fill, colour, and calling another picture. There are 30 in part one and 33 in part two.

![a screen being drawn](imagenes/se_dibuja.gif)

- **Both parts carry the same 51 objects.** The ones that do not belong in a part have their names wiped.
- **The loading screens come from the Spectrum**: they are copied to the address they had there, and from there moved to the MSX with the sums made for that machine (0x8831).
- **There is no sound.**
