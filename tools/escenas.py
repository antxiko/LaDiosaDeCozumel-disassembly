#!/usr/bin/env python3
"""Los GIF: el juego ejecutado y las imagenes que pinta el haz, a su ritmo (50 por segundo). Las letras las pone el guion cuando el juego espera una tecla.

Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
import solucion as S  # noqa: E402


class Camara:
    def __init__(self, j):
        self.j, self.im, self.t, self.k = j, [], [], 0

    def foto(self, n=1):
        i = np.frombuffer(bytes(self.j.g.cuadro), np.uint8).reshape(192, 256)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += n

    def hasta_linea(self, espera=60):
        """Hasta que el juego pide una linea; a cada tecla suelta le contesta tras una espera."""
        while True:
            p = self.j.g.un_cuadro(P.TECLA, P.TECLA_TIEMPO, P.PAUSA)
            if p is None:
                self.foto()
            elif p == P.PAUSA:
                self.j._tecla(0)
            elif self.j.g.w(self.j.g.z.sp) in P.DE_LINEA:
                return
            else:
                self.foto(espera)
                self.j._tecla(32)

    def orden(self, t, lee=130):
        for c in t:
            self.j._tecla(ord(c))
            self.hasta_linea()
            self.foto(5)
        self.j._tecla(13)
        self.hasta_linea()
        self.foto(lee)

    def guarda(self, ruta, escala=2, cola=1.5):
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * max(2, b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-20s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def principio():
    """Las primeras ordenes de la partida."""
    c = Camara(S.empieza("a"))
    c.foto(80)
    for o in S.ordenes("a")[:5]:
        c.orden(o)
    return c


def se_dibuja():
    """Como se dibuja una pantalla: la taberna, linea a linea y relleno a relleno. Se pone la localidad 11 en su marca."""
    j = S.empieza("a")
    j.pon_objeto(11, 253)
    for v in (0, 0x2000):
        j.g.vram[v:v + 0x1800] = bytes(0x1800)
    j.a(11)
    c = Camara(j)
    c.hasta_linea()
    c.foto(100)
    return c


def hasta_orden(cara, cual, veces=1):
    """La partida, jugada con la solucion hasta justo antes de esa orden."""
    j, o = S.empieza(cara), S.ordenes(cara)
    k = [i for i, x in enumerate(o) if x == cual][veces - 1]
    for x in o[:k]:
        j.orden(x)
    c = Camara(j)
    c.foto(40)
    return c


def la_diosa():
    """Dentro del templo: se rompe la losa, se baja al sepulcro y la diosa abre los ojos."""
    c = hasta_orden("b", "LEVANTAR LOSA CON BARRA")
    for x in ("LEVANTAR LOSA CON BARRA", 'DECIR A ZYANYA "BAJA"', 'DECIR A ZYANYA "BAJA"', "BAJAR", "EXAMINAR DIOSA"):
        c.orden(x)
    return c


def el_final():
    """Las dos ultimas ordenes de la segunda parte. Se llega jugando las dos soluciones enteras."""
    c = hasta_orden("b", "EXAMINAR BARCO")
    c.orden("EXAMINAR BARCO")
    c.orden("SUBIR AL BARCO", 250)
    return c


ESCENAS = [principio, se_dibuja, la_diosa, el_final]


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for f in ESCENAS:
        if not cuales or f.__name__ in cuales:
            f().guarda(os.path.join(d, f.__name__ + ".gif"))


if __name__ == "__main__":
    main(*(sys.argv[1:] or ["work/web/gif"]))
