"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import collections
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "comettail.rom"), "rb") as _f:
    ROM = _f.read()
ASM, NOTAS = lee("src", "comettail.asm"), lee("src", "comettail.notes")
INS = [(int(m.group(2), 16), ";" in m.group(3)) for m in re.finditer(r"^\t(?!def[bwms])([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DATOS = [(int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS, re.M)]
LS = B.lineas(B.leido())[0]
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "a054ddeaf471212764cc596bcbd30e94b10e6c28")
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0x17D0:0x17D9]), (0x97D0, b"ASCII-MSX"))

    def test_cuarenta_por_ciento_comentado(self):
        self.assertGreaterEqual(100 * sum(c for _, c in INS), 40 * len(INS))

    def test_las_llamadas_tienen_nombre(self):
        self.assertEqual(re.findall(r"call (?:n?[zc],|p[oe]?,|m,)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        donde, hay = [int(x, 16) for x in re.findall(r"^C 0x([0-9A-F]{4})", NOTAS, re.M)], {a for a, _ in INS}
        self.assertEqual([hex(d) for d in donde if d not in hay], [])
        self.assertEqual([hex(d) for d, n in collections.Counter(donde).items() if n > 1], [])

    def test_ni_un_byte_sin_explicar(self):
        dueno = bytearray(0x4000)
        for k, a, b in json.loads(lee("work", "comettail.trace.json"))["blocks"]:
            if k == "c":
                dueno[a - 0x8000:b - 0x8000] = b"\x01" * (b - a)
        for a, b in DATOS:
            self.assertFalse(any(dueno[a - 0x8000:b - 0x8000]), hex(a))
            dueno[a - 0x8000:b - 0x8000] = b"\x02" * (b - a)
        self.assertEqual(dueno.count(0), 0)

    def test_el_basic_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "comettail.bas"))
        self.assertEqual((len(t), t), (6019, B.leido()[:len(t)]))
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_las_50_escenas(self):
        self.assertEqual(ROM[0x2FFE] | ROM[0x2FFF] << 8, 50)
        fin = 0
        for n in range(50):
            a = (ROM[0x3000 + 2 * n] | ROM[0x3001 + 2 * n] << 8) - 0x8000
            while ROM[a]:
                x, y, x2, y2 = ROM[a:a + 4]
                self.assertTrue(x == x2 or y == y2, n + 1)
                self.assertTrue(0 < min(x, x2) and max(x, x2) < 31 and 0 < min(y, y2) and max(y, y2) < 23, n + 1)
                a += 4
            fin = max(fin, a + 1)
        self.assertEqual((fin, ROM[0x3FE6:]), (0x3FE6, ROM[0x3FD6:0x3FE6] + ROM[0x3F9E:0x3FA8]))

    def test_la_contrasena_y_los_creditos(self):
        self.assertIn("CHR$(16)", TEXTO[20105])
        self.assertIn('"ABETTER"', TEXTO[3020])
        self.assertTrue(TEXTO[60040].endswith('"OVERb;'))
        self.assertIn(b"Written by H.Nagahara", ROM[0x2000:0x20BD])

    def test_los_saltos_sin_pisar(self):
        z = [y[0] for _, _, b in LS for _, y, _ in B.trozos(b) if y[0] in (0x0D, 0x0E) and len(y) == 3]
        self.assertEqual((z.count(0x0D), z.count(0x0E)), (62, 2))


if __name__ == "__main__":
    unittest.main()
