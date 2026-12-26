"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import aventura as A  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import monta_cintas  # noqa: E402

BD = {c: A.Daad(A.memoria([(modulos.crudo("aventura_" + c), 0x100), (modulos.crudo("dibujos_" + c), modulos.org("dibujos_" + c))]), {}) for c in "ab"}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_cintas_se_montan(self):
        """Con los dieciseis trozos salen las dos cintas. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in modulos.MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(modulos.crudo(m))
            for c, h in monta_cintas.sumas().items():
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), h)
        finally:
            shutil.rmtree(d)

    def test_el_mismo_interprete(self):
        """El interprete y el buscador de RAM son iguales en las dos caras; de la pantalla de carga, el programa y sus colores."""
        for f in ("17_6", "07_1"):
            self.assertEqual(modulos.cuerpo("a", f), modulos.cuerpo("b", f))
        self.assertEqual(modulos.crudo("portada_a")[:0x100], modulos.crudo("portada_b")[:0x100])
        self.assertNotEqual(modulos.crudo("portada_a"), modulos.crudo("portada_b"))

    def test_los_trozos_hacen_los_ficheros(self):
        for c, fs in modulos.FICHEROS.items():
            for f, ps in fs:
                self.assertEqual(b"".join(modulos.trozo(p, modulos.crudo(p.partition(":")[0])) for p in ps), modulos.cuerpo(c, f))

    def test_el_trozo_repetido(self):
        """Lo que sobra en el quinto fichero de la primera cinta es la base de datos desde 0x3F20."""
        self.assertEqual(modulos.crudo("repetido_a"), modulos.crudo("aventura_a")[0x3F20 - 0x100:][:0x4D0])


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m in modulos.CODIGO:
            org, hecho = modulos.org(m), bytearray(modulos.tam(m))
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[a - org:b - org] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_los_datos_con_nombre(self):
        """En la base de datos no queda ni un byte sin saber que es; en los dibujos, cinco sueltos en una y seis en la otra."""
        for c in "ab":
            self.assertNotIn("DATA_resto", lee("src", "aventura_%s.asm" % c))
            self.assertEqual(len(re.findall("DATA_resto", lee("src", "dibujos_%s.asm" % c))), 3)

    def test_rutinas_con_nombre(self):
        for m in modulos.CODIGO:
            self.assertEqual(re.findall(r"\tcall (L_[0-9A-Fa-f]{4})", lee("src", m + ".asm")), [], m)

    def test_comentarios(self):
        t = lee("src", "interprete.asm")
        n = [x for x in t.splitlines() if re.match(r"^\t.*;[0-9a-f]{4}", x)]
        self.assertGreater(len(n), 3700)
        self.assertGreater(sum(x.count(";") > 1 for x in n) / len(n), 0.38)

    def test_segunda_linea(self):
        for m in modulos.MODULOS:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; LA DIOSA DE COZUMEL - MSX \(Dinamic\) - ")


class Aventura(unittest.TestCase):
    def test_cifras(self):
        self.assertEqual([(d.v, d.n_loc, d.n_obj, d.n_men, d.n_sis, d.n_pro) for d in BD.values()], [(2, 55, 51, 154, 249, 71), (2, 56, 51, 183, 249, 73)])
        self.assertEqual([len(d.vocabulario()) for d in BD.values()], [347, 388])
        for d in BD.values():
            d.ordenes()
            self.assertEqual(d.mal, [])

    def test_la_tabla_de_la_version_2(self):
        """128 rutinas en 0xB775; las cuatro ordenes que no existen van a la misma. Cada una se salta los parametros que dice tools/aventura.py."""
        i = modulos.crudo("interprete")
        w = [i[0x775 + 2 * k] | i[0x776 + 2 * k] << 8 for k in range(128)]
        self.assertEqual([k for k in range(128) if w[k] == 0xB770], [101, 120, 122, 124])
        d = BD["a"]
        self.assertEqual([(d.nom[k], d.par[k]) for k in (61, 64, 86, 87)], [("EXTERN", 1), ("BEEP", 1), ("PROMPT", 1), ("GRAPHIC", 2)])
        self.assertEqual(i[0xF14:0xF17], bytes([0xC3, 0x31, 0xB4]))        # BEEP es un salto a orden_hecha, que se salta un byte

    def test_ninguna_orden_que_no_existe(self):
        for d in BD.values():
            self.assertFalse([x for x in d.ordenes() for q, _a in x["que"] if q in ("CALL", "c120", "c122", "c124")])

    def test_el_parche_de_anykey(self):
        """Los siete bytes que van a 0xF975: en la primera cinta llaman a 0xC83B y en la segunda a 0xC38B, en medio de d_line."""
        self.assertEqual([modulos.crudo("sube_resto_" + c)[0x1A:0x21].hex() for c in "ab"], ["cd3bc8cdd3c8c9", "cd8bc3cdd3c8c9"])

    def test_los_dibujos(self):
        """La segunda parte manda pintar el dibujo 39, y no lo hay."""
        self.assertEqual([len(d.dibujos()) for d in BD.values()], [30, 33])
        self.assertEqual(sum(("LET", [2, 39]) in x["que"] and ("PICTURE", ["@2"]) in x["que"] for x in BD["b"].ordenes()), 2)


class Mapa(unittest.TestCase):
    def test_estan_todas(self):
        """En el mapa estan todas las localidades donde se puede estar."""
        self.assertEqual({s["n"] for s in mapa.sitios("a")}, set(range(4, 30)) - {25, 27, 28})
        self.assertEqual({s["n"] for s in mapa.sitios("b")}, set(range(29, 56)))

    def test_todo_traducido_y_con_pantalla(self):
        for c in "ab":
            p = [(s["x"], s["y"]) for s in mapa.sitios(c)]
            self.assertEqual(len(p), len(set(p)))
            for s in mapa.sitios(c):
                self.assertTrue(s["texto_es"] and s["texto_en"] and s["nombre_en"], (c, s["n"]))

    def test_las_salidas(self):
        """Las salidas del mapa llevan a localidades que estan en el."""
        for c in "ab":
            ns = {s["n"] for s in mapa.sitios(c)}
            self.assertTrue(all(x["a"] in ns for s in mapa.sitios(c) for x in s["salidas"]))


class Entrega(unittest.TestCase):
    def test_sin_restos_de_otros_juegos(self):
        malo = re.compile("jabato|fideo|oburrix|phoenix|west ?bank|buggy|quijote|hardest|\\bconsol(a|e)\\b", re.I)
        for f in glob.glob(os.path.join(RAIZ, "tools", "*.py")) + glob.glob(os.path.join(RAIZ, "tools", "*.c")) + glob.glob(os.path.join(RAIZ, "src", "*")) + \
                [os.path.join(RAIZ, "Makefile")]:
            with open(f, encoding="utf-8") as h:
                self.assertIsNone(malo.search(h.read()), f)


if __name__ == "__main__":
    unittest.main()
