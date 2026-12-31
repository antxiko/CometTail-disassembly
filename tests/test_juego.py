"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_la_contrasena_y_la_escena_46(self):
        p = J.contrasena(46)
        self.assertEqual(p.m.linea(), 3045)
        p.m.pulsa("espacio")
        p.m.espera(3049, 3050, *range(30000, 30030))
        p.m.pulsa()
        self.assertEqual(p.escena(), 3)
        self.assertEqual(p.m.w(0xEE0C), 45)

    def test_el_piloto_pasa_las_tres_primeras(self):
        p = J.Partida(5)
        self.assertEqual([p.escena() for _ in range(3)], [3, 3, 3])
        self.assertGreaterEqual(p.largo(), 60)
        self.assertEqual(p.m.w(0xEE0C), 2)


if __name__ == "__main__":
    unittest.main()
