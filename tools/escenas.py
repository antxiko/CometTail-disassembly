#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Las 50 escenas y los dibujos salen de la ROM; lo demas, del cartucho en marcha y manejado solo con las teclas.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a = m.reloj
    corre()
    o = onda(m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def caracteres():
    """Los dibujos de los caracteres del juego y el color de cada grupo de ocho, como los carga A9B8."""
    b = lambda a, n: ROM[a - 0x8000:a - 0x8000 + n]                                    # noqa: E731
    t = {0: bytes(8), 0xA8: b"\xff" * 8, 0xB8: b"\xff" * 8, 0xB0: b(0xAE36, 8), 0xC8: b(0xAE3E, 8)}
    for i in range(14):
        t[0x80 + i] = t[0x90 + i] = b(0xAD9E + 8 * i, 8)
    for i in range(5):
        t[0xA0 + i] = b(0xAE0E + 8 * i, 8)
    t[0x2A], t[0x2B] = b(0xAD8E, 8), b(0xAD96, 8)
    return t, b(0xAE46, 32)


def pinta(im, x, y, c):
    t, col = caracteres()
    for f in range(8):
        for k in range(8):
            im.putpixel((x + k, y + f), tuple(vdp.PALETA[col[c >> 3] >> 4 if t[c][f] >> (7 - k) & 1 else (col[c >> 3] & 15) or 1]))


def linea(q, x, y, x2, y2, c):
    """La rutina AC72: si las columnas son distintas, horizontal."""
    if x != x2:
        for k in range(min(x, x2), max(x, x2) + 1):
            q[k, y] = c
    else:
        for k in range(min(y, y2), max(y, y2) + 1):
            q[x, k] = c


def escena(n):
    """La escena n (de 1 a 50), desde la ROM: casilla -> caracter."""
    q = {}
    for i in range(8):
        linea(q, *ROM[0x2BDE + 5 * i:][:5])
    a = (ROM[0x3000 + 2 * n - 2] | ROM[0x3001 + 2 * n - 2] << 8) - 0x8000
    while ROM[a]:
        linea(q, *ROM[a:a + 4], 0xB0)
        a += 4
    return q


def escenas():
    f = ImageFont.load_default(12)
    for k in range(5):
        w = Image.new("RGB", (5 * 248 + 8, 2 * 210 + 6), (24, 24, 32))
        d = ImageDraw.Draw(w)
        for i in range(10):
            x, y = 8 + i % 5 * 248, 18 + i // 5 * 210
            im = Image.new("RGB", (256, 192))
            for (cx, cy), c in escena(10 * k + i + 1).items():
                pinta(im, 8 * cx, 8 * cy, c)
            w.paste(im.crop((8, 0, 248, 192)), (x, y))
            d.text((x, y - 15), str(10 * k + i + 1), fill=(255, 255, 255), font=f)
        w.save(os.path.join(CAR, "escenas_%d.png" % (k + 1)))


def dibujos():
    f = ImageFont.load_default(12)
    w = Image.new("RGB", (560, 230), (24, 24, 32))
    d = ImageDraw.Draw(w)
    filas = [[0x80 + i for i in range(14)], [0x90 + i for i in range(14)], [0xA0, 0xA1, 0xA2, 0xA3, 0xA4, 0xA8, 0xB0, 0xB8, 0xC8, 0x2A, 0x2B]]
    for j, fi in enumerate(filas):
        for i, c in enumerate(fi):
            im = Image.new("RGB", (8, 8))
            pinta(im, 0, 0, c)
            w.paste(im.resize((32, 32), Image.NEAREST), (8 + 39 * i, 20 + 54 * j))
            d.text((8 + 39 * i, 4 + 54 * j), "%02X" % c, fill=(255, 255, 255), font=f)
    for i in range(8):
        im = Image.new("RGB", (8, 8), (0, 0, 0))
        for y in range(8):
            for x in range(8):
                if ROM[0x2E66 + 8 * i + y] >> (7 - x) & 1:
                    im.putpixel((x, y), tuple(vdp.PALETA[11]))
        w.paste(im.resize((32, 32), Image.NEAREST), (8 + 39 * i, 20 + 54 * 3))
        d.text((8 + 39 * i, 4 + 54 * 3), str(i), fill=(255, 255, 255), font=f)
    w.save(os.path.join(CAR, "dibujos.png"))


def presentacion():
    m = Maquina()
    m.enciende()
    m.espera(10080)
    m.cuadros(5)
    png(m, "portada")
    e = m.guarda()
    m.espera(10110, 10120)
    while m.hasta(0xA267, tope=2000) != 0xA267:
        pass
    c = Cinta(m)
    while m.linea() == 10120 and len(c.t) < 700:
        m.cuadros(1)
        c()
    gif(c.t, "demostracion", pausa=1500)
    m.recupera(e)
    m.pulsa("espacio")
    m.espera(130, *range(20000, 20090))
    m.pulsa()
    m.espera(20090, 20100, 20105)
    png(m, "menu")


def entera():
    """La partida entera: las 50 escenas con el piloto, y lo que pasa despues."""
    p = J.Partida(5)
    m, ini, fallos, n = p.m, None, [], 0
    while True:
        antes, c = m.guarda(), Cinta(m)
        n = m.w(0xEE0C) + 1 if ini else 1
        r = p.escena()
        ini = ini or m.cuadro
        n = m.w(0xEE0C) + 1
        if r != 3:
            fallos.append(n)
        elif n in (4, 17, 30):                                          # la repite, para verla
            e = m.guarda()
            m.recupera(antes)
            p.mira = c
            p.escena()
            p.mira = lambda: None
            p.anda(1)
            gif(c.t, "escena_%d" % n, pausa=1500)
            m.recupera(e)
        if r == 3 and n == 1:
            m.espera(1086)
            png(m, "premio")
        if r == 3 and n == 50:
            break
    m.espera(60060)
    MED["fallos"], MED["cuadros"] = fallos, m.cuadro - ini
    m.cuadros(5)
    png(m, "final")
    print("50 escenas,", fallos, MED["cuadros"])


def dos():
    p = J.Partida(4, dos=True)
    m, c = p.m, Cinta(p.m)
    p.mira = c
    r = p.escena()
    MED["dos"] = [m.mem[J.AMA], m.mem[J.AZU]]
    print("dos jugadores", MED["dos"])
    p.mira = lambda: None
    m.espera(2086, 50050, 2030)
    p.mira = c
    p.anda(30)
    gif(c.t, "dos_jugadores", pausa=2000)


def secreto():
    p = J.contrasena(46)
    m = p.m
    Image.frombytes("P", (256, 192), bytes(p.foto)).size
    im = imagen(p.foto)
    im.convert("RGB").resize((512, 384), Image.NEAREST).save(os.path.join(CAR, "contrasena.png"))
    m.pulsa("espacio")
    m.espera(3049, 3050, *range(30000, 30030))
    m.pulsa()
    r = p.escena()
    m.espera(3110, 150, 160, 170, 45100)
    print("escena 46 con la contrasena:", r)
    MED["escena46"] = r
    png(m, "contrasena_final")


def musicas():
    m = Maquina()
    m.enciende()
    m.espera(10065)
    e = m.guarda()
    graba(m, "musica_portada", lambda: m.espera(10100, 10110))
    m.recupera(e)
    p = J.Partida(3)
    m = p.m
    e = m.guarda()
    m.recupera(p.menu)
    m.pulsa("derecha")
    m.espera(20160)
    graba(m, "menu", lambda: m.cuadros(20))
    m.recupera(e)
    ant = [None, None]

    def hasta(cond):                                                    # se queda una vuelta antes de que pase
        def para():
            if cond():
                return True
            ant[0], ant[1] = ant[1], m.guarda_corto()
            return False
        return para
    p.escena(para=hasta(lambda: m.mem[J.AMA + 13] == 1))
    m.recupera_corto(ant[1])
    graba(m, "comer", lambda: m.cuadros(75))
    m.recupera(e)
    p.escena(para=lambda: m.mem[J.AZU + 12] > 0 or m.mem[J.AMA + 12] > 0)
    graba(m, "encoger", lambda: m.cuadros(75))
    m.recupera(e)
    r = p.escena()
    assert r == 3
    graba(m, "musica_exito", lambda: (m.espera(1085), m.espera(1086)))
    m.recupera(e)
    while m.hasta(J.VUELTA, tope=2000) != J.VUELTA:
        pass
    m.pulsa("arriba")                                                   # todo recto hasta la pared
    while m.hasta(0xA98D, tope=3000) != 0xA98D:
        pass
    m.pulsa()
    graba(m, "choque", lambda: m.cuadros(130))
    while not 50005 <= m.linea() < 50060:
        m.hasta(J.VUELTA, tope=1)
        m.pulsa("arriba")
    m.pulsa()
    graba(m, "musica_final", lambda: (m.espera(50050), [m.cuadros(1) for _ in range(900) if m.linea() == 50050]))
    png(m, "game_over")


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["escenas", "dibujos", "presentacion", "secreto", "dos", "musicas", "entera"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
