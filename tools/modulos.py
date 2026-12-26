#!/usr/bin/env python3
"""Que trozo de la cinta es cada listado, y donde se ejecuta o se usa.

Cada cara son un cargador en BASIC y siete ficheros BIN. Los de datos llevan detras el programa que los pone en su sitio. La base de datos y los dibujos
no caben en un solo fichero, y un trozo de cada cara viaja en el septimo.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
# listado: (cara, [(fichero, desde, cuantos bytes)...], direccion donde se usa, que es)
MODULOS = {
    "ranuras": ("a", [("07_1", 0, 161)], 0x9000, "busca donde esta la RAM"),
    "portada_a": ("a", [("09_2", 0, 7169)], 0x8800, "la pantalla de carga de la primera parte y el programa que la ensena"),
    "portada_b": ("b", [("09_2", 0, 7169)], 0x8800, "la pantalla de carga de la segunda parte y el programa que la ensena"),
    "interprete": ("a", [("17_6", 0, 0x20AC)], 0xB000, "el interprete DAAD, igual en las dos partes"),
    "aventura_a": ("a", [("11_3", 0, 0x3E20), ("13_4", 0, 0x3E20)], 0x0100, "la base de datos de la primera parte"),
    "aventura_b": ("b", [("11_3", 0, 0x3F00), ("13_4", 0, 0x4000), ("19_7", 0, 0x69A)], 0x0100, "la base de datos de la segunda parte"),
    "dibujos_a": ("a", [("19_7", 0, 0x4D0), ("15_5", 0x4D0, 0x29C9)], 0x8167, "los dibujos de la primera parte"),
    "dibujos_b": ("b", [("15_5", 0, 0x2875)], 0x878C, "los dibujos de la segunda parte"),
    "repetido_a": ("a", [("15_5", 0, 0x4D0)], 0x84D0, "un trozo que sobra en el quinto fichero de la primera cinta"),
    "sube_datos_a0": ("a", [("11_3", 0x3E20, 31)], 0xC2F0, "lleva a su sitio el primer trozo de la base de datos (primera parte)"),
    "sube_datos_a1": ("a", [("13_4", 0x3E20, 31)], 0xC2F0, "lleva a su sitio el segundo trozo de la base de datos (primera parte)"),
    "sube_dibujos_a": ("a", [("15_5", 0x2E99, 14)], 0xB369, "lleva a su sitio casi todos los dibujos (primera parte)"),
    "sube_resto_a": ("a", [("19_7", 0x4D0, 34)], 0xD580, "lleva a su sitio el resto de los dibujos y arranca (primera parte)"),
    "sube_datos_b0": ("b", [("11_3", 0x3F00, 31)], 0xC3D0, "lleva a su sitio el primer trozo de la base de datos (segunda parte)"),
    "sube_datos_b1": ("b", [("13_4", 0x4000, 31)], 0xC4D0, "lleva a su sitio el segundo trozo de la base de datos (segunda parte)"),
    "sube_resto_b": ("b", [("19_7", 0x69A, 34)], 0xD74A, "lleva a su sitio el resto de la base de datos y arranca (segunda parte)"),
}
DATOS = [m for m in MODULOS if m.split("_")[0] in ("aventura", "dibujos", "repetido")]
CODIGO = [m for m in MODULOS if m not in DATOS]
# cada fichero de cada cara, con los listados que lo hacen (con :n, el trozo n del listado)
FICHEROS = {
    "a": [("07_1", ["ranuras"]), ("09_2", ["portada_a"]), ("11_3", ["aventura_a:0", "sube_datos_a0"]), ("13_4", ["aventura_a:1", "sube_datos_a1"]),
          ("15_5", ["repetido_a", "dibujos_a:1", "sube_dibujos_a"]), ("17_6", ["interprete"]), ("19_7", ["dibujos_a:0", "sube_resto_a"])],
    "b": [("07_1", ["ranuras"]), ("09_2", ["portada_b"]), ("11_3", ["aventura_b:0", "sube_datos_b0"]), ("13_4", ["aventura_b:1", "sube_datos_b1"]),
          ("15_5", ["dibujos_b"]), ("17_6", ["interprete"]), ("19_7", ["aventura_b:2", "sube_resto_b"])]}


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def cuerpo(cara, f):
    return lee(W, "cinta_" + cara, f + ".bin")[6:]


def crudo(m):
    c, t, _o, _q = MODULOS[m]
    return b"".join(cuerpo(c, f)[d:d + n] for f, d, n in t)


def trozo(p, b):
    """De los bytes b del listado p ("nombre" o "nombre:n"), los que van en ese fichero."""
    m, _s, k = p.partition(":")
    if not k:
        return b
    ns = [n for _f, _d, n in MODULOS[m][1]]
    d = sum(ns[:int(k)])
    return b[d:d + ns[int(k)]]


def org(m):
    return MODULOS[m][2]


def tam(m):
    return sum(n for _f, _d, n in MODULOS[m][1])


if __name__ == "__main__":
    import sys
    if sys.argv[1] == "prepara":
        for c, fs in FICHEROS.items():                             # entre todos los listados, los ficheros enteros
            for f, ps in fs:
                assert b"".join(trozo(p, crudo(p.partition(":")[0])) for p in ps) == cuerpo(c, f), (c, f)
        for m in MODULOS:
            b = crudo(m)
            assert len(b) == tam(m), (m, len(b), tam(m))
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(b)
    elif sys.argv[1] == "org":
        print("0x%04X" % org(sys.argv[2]))
    elif sys.argv[1] == "tam":
        print(tam(sys.argv[2]))
    elif sys.argv[1] == "titulo":
        print("LA DIOSA DE COZUMEL - MSX (Dinamic) - " + MODULOS[sys.argv[2]][3])
