#!/usr/bin/env python3
"""La pantalla de carga, los titulos y el dibujo de cada localidad, pintados por el propio juego (tools/partida.py): se escribe la localidad en su marca y
se vuelve a empezar el proceso 0. Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402
import solucion as S  # noqa: E402

ALTO = 120                                                       # la fila del titulo y las 14 del dibujo
SITIOS = {"a": [n for n in range(4, 30) if n not in (25, 27, 28)], "b": range(29, 56)}


def sacar(j, m, n):
    """Las quince filas de arriba. Donde no hay dibujo, el juego usa toda la pantalla para el texto: la marca 85 a 255 hace que la limpie antes."""
    for d in (0, 255):
        j.g.vuelve(m)
        if j.cara == "b":
            j.pon_marca(155, 0)                                  # sin la chica
        j.pon_objeto(0, 254)
        j.pon_objeto(11, 253)
        j.pon_marca(226, 200)                                    # lo que le queda al quinque
        j.a(n, dibujo=d)
        j.hasta_linea()
        if j.marca(85):
            break
    return j.g.indices()[:ALTO].copy(), d == 0


def guarda(i, f, escala=2):
    pantalla.a_imagen(i, escala).save(f)


def carga(c):
    """La pantalla de carga: puntos y colores del Spectrum, con las tablas de color de src/portada_*.asm."""
    b, o = modulos.crudo("portada_" + c), modulos.org("portada_" + c)
    z, at, tinta, papel = b[0x8900 - o:0xA100 - o], b[0xA100 - o:0xA400 - o], b[0x88AC - o:], b[0x88B4 - o:]
    r = np.zeros((192, 256), np.uint8)
    for y in range(192):
        for x in range(32):
            p, k = z[(y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | x], at[(y >> 3) * 32 + x]
            v = tinta[k & 7] | papel[k >> 3 & 7]
            for q in range(8):
                r[y, 8 * x + q] = v >> 4 if p & 0x80 >> q else v & 15
    return r


def explosion(j, m):
    """El dibujo 27, a pantalla completa: abrir un quinque encendido, o encender petroleo a la vista."""
    j.g.vuelve(m)
    j.a(27)
    j.hasta_linea(sueltas=1)
    return j.g.indices().copy()


def main(d):
    os.makedirs(d, exist_ok=True)
    sin = []
    for c in "ab":
        guarda(carga(c), os.path.join(d, "carga_%s.png" % c))
        if c == "b":
            guarda(P.Juego(c).g.indices(), os.path.join(d, "titulo_b.png"))
        j = S.empieza(c)
        m = j.g.guarda()
        for n in SITIOS[c]:
            i, hay = sacar(j, m, n)
            guarda(i, os.path.join(d, "loc_%s_%02d.png" % (c, n)))
            if not hay:
                sin.append("%s%d" % (c, n))
        if c == "a":
            guarda(explosion(j, m), os.path.join(d, "explosion.png"))
    print("sin dibujo:", " ".join(sin))
    print(len(os.listdir(d)), "imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
