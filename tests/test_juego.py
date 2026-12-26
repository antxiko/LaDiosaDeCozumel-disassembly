"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados. Hace falta la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import imagenes  # noqa: E402
import modulos  # noqa: E402
import solucion  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import OBJETOS, Juego  # noqa: E402


def hasta(cara, cual, **k):
    """La partida de la solucion, hasta justo antes de esa orden."""
    j, o = solucion.empieza(cara, **k), solucion.ordenes(cara)
    for x in o[:o.index(cual)]:
        j.orden(x)
    return j


class Carga(unittest.TestCase):
    def test_las_dos_cintas(self):
        """RUN"CAS:" deja en la memoria la base de datos, los dibujos y el interprete de los listados."""
        for c in "ab":
            g = Maquina().carga(c)
            for m in ("aventura_" + c, "dibujos_" + c):
                o, n = modulos.org(m), modulos.tam(m)
                n = min(n, 0xB000 - o)                       # el ultimo byte de los dibujos de la segunda lo pisa el interprete
                self.assertEqual(bytes(g.mem[o:o + n]), modulos.crudo(m)[:n], m)
            i = modulos.crudo("interprete")
            self.assertEqual(bytes(g.mem[0xB00A:0xB000 + len(i)]), i[10:])

    def test_las_pantallas_de_carga(self):
        """La que pinta tools/imagenes.py es la que deja el juego en la VRAM."""
        for c, b in (("a", 0xC2F1), ("b", 0xC3D1)):
            g = Maquina().carga(c, hasta=b)
            self.assertTrue((g.indices() == imagenes.carga(c)).all(), c)


class Solucion(unittest.TestCase):
    def test_primera_parte(self):
        """Se acaba con 50 puntos y la partida grabada, con Zyanya al lado."""
        j, r = solucion.juega("a")
        self.assertIn("Tu posición ha sido salvada", r[-1][2])
        self.assertEqual((j.grabada[30], j.grabada[38], j.grabada[156]), (50, 53, 10))

    def test_segunda_parte(self):
        _j, r = solucion.juega("b")
        self.assertEqual(r[-1][1], 51)
        self.assertIn("¡Felicidades! Has terminado La Diosa de Cozumel", r[-1][2])


class Anykey(unittest.TestCase):
    def test_con_dibujos(self):
        """En la segunda cinta, tal como viene, encender el quinque acaba en "Error 103" y la partida vuelve a empezar."""
        j = hasta("b", "ENCENDER QUINQUE", arregla=False)
        self.assertIn("Error 103", j.orden("ENCENDER QUINQUE"))
        self.assertEqual(j.marca(38), 0)

    def test_sin_dibujos(self):
        """Con TEXTO se llega mas lejos, pero el collar de Palenque, que hace falta, tambien pide una tecla."""
        j = solucion.empieza("b", arregla=False)
        j.orden("TEXTO")
        for o in solucion.ordenes("b"):
            t = j.orden(o)
            if j.marca(38) == 0:
                break
        self.assertIn("Quedas libre de su recuerdo para siempre", t)
        self.assertIn("Error 103", t)


class Secretos(unittest.TestCase):
    def test_ad(self):
        self.assertIn("Eva Samitier", solucion.empieza("a").orden("AD"))
        self.assertIn("Hello to Chus Montané", solucion.empieza("b").orden("AD"))

    def test_abrete_sesamo(self):
        self.assertIn("Alí Babá", hasta("b", 'DECIR "IX CHELL"').orden("ABRETE SESAMO"))

    def test_la_losa_sin_la_barra(self):
        """LEVANTAR LOSA CON BARRA funciona aunque la barra se haya quedado en otro sitio."""
        j = hasta("b", "LEVANTAR LOSA CON BARRA")
        j.pon_objeto(38, 53)
        self.assertIn("La tumba está abierta", j.orden("LEVANTAR LOSA CON BARRA"))

    def test_el_maton_contesta_a_todo(self):
        """Despues de decirle TEMPLO, casi cualquier orden acaba en su pregunta, aunque se este lejos."""
        j = hasta("b", 'DECIR AL MATON "DIGO IX CHELL"')
        for o in ("MIRAR", "I"):
            self.assertIn("¿Cómo pudiste entrar?", j.orden(o))
        self.assertIn("¿Cómo pudiste entrar?", j.orden('DECIR AL MATON "IX CHELL"'))

    def test_comprar_el_barco(self):
        """COMPRAR BARCO no mira el dinero que se lleva; DAR BILLETES si."""
        j = hasta("b", "DAR BILLETES AL DUEÑO")
        self.assertIn("si no lo tienes", j.orden("COMPRAR BARCO"))
        self.assertEqual(j.g.mem[OBJETOS + 41], 252)
        self.assertIn("Trato hecho", j.orden("DAR BILLETES AL DUEÑO"))

    def test_la_segunda_sin_la_primera(self):
        """Sin una partida grabada no se entra: pide el nombre del fichero."""
        self.assertIn("Para jugar debes cargar una posición", Juego("b").texto)


if __name__ == "__main__":
    unittest.main()
