#!/usr/bin/env python3
"""Llegar a una partida y jugarla, solo con el teclado.

    p = Partida(nivel=5)      portada, menu, un jugador; se queda en la primera escena
    p.escena()                juega una escena con el piloto; devuelve como acaba el cometa amarillo
    contrasena(n)             CTRL+P, ABETTER y la escena n

El piloto mira la pantalla del juego (la tabla de nombres) y las reglas leidas en el codigo: va por el camino mas corto a la comida
sin meterse donde no cabe, y con 60 trozos de cola, a la puerta.
"""
import os
import sys
from collections import deque

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

VUELTA, FIN = 0xA0D7, 0xA15D                                          # con un jugador
VUELTA2, FIN2 = 0xA188, 0xA242                                        # con dos
AMA, AZU = 0xEE26, 0xEE4A                                               # las fichas de los dos cometas
LETRA = ("w", "d", "s", "a")
PUERTA = {AMA: (15, 0), AZU: (15, 23)}
TECLA = ("arriba", "derecha", "abajo", "izquierda")
PASO = ((0, -1), (1, 0), (0, 1), (-1, 0))


class Partida:
    def __init__(self, nivel=3, m=None, dos=False, antes=0):
        m = self.m = m or Maquina()
        self.mira, self.dos = lambda: None, dos
        m.enciende()
        m.espera(10080)
        m.cuadros(30 + antes)
        m.pulsa("espacio")
        m.espera(130, *range(20000, 20090))
        m.pulsa()
        m.espera(20090, 20100, 20105)
        m.cuadros(20)
        for t, v, n in (("derecha", "L", nivel), ("izquierda", "L", nivel), ("abajo", "G", 2 if dos else 1)):
            while (m.valor(v) < n) if t != "izquierda" else (m.valor(v) > n):
                a = m.valor(v)
                m.pulsa(t)
                while m.valor(v) == a:
                    m.cuadros(1)
                m.pulsa()
                m.espera(20090, 20100, 20105)
                m.cuadros(4)
        self.menu = m.guarda()
        m.pulsa("espacio")
        m.espera(21030, 21040, *range(30000, 35060))
        m.pulsa()

    def anda(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            self.mira()

    def largo(self, f=AMA):
        return self.m.w(f + 15)

    def cola(self, f):
        """Las casillas de un cometa, de la punta de la cola a la cabeza, de su cola circular."""
        m, n = self.m, self.m.w(0xF3BD)
        q, a, z = m.w(f + 17), m.w(f + 32), m.w(f + 21)
        r = []
        while True:
            c = m.w(q + a) - n
            r.append((c % 32, c // 32))
            if a == z:
                return r
            a = a + 2 & 0x3FF

    def campo(self, yo):
        """Lo que estorba: casilla -> en cuantos pasos se queda libre (las paredes, nunca)."""
        m, n = self.m, self.m.w(0xF3BD)
        t = {(x, y): 9999 for y in range(24) for x in range(32) if m.vram[n + 32 * y + x] not in (0, 0x8C, 0x9C)}
        for f in (AZU, AMA):
            if m.mem[f] == 0:
                for i, c in enumerate(self.cola(f)):
                    t[c] = i + 1 + m.mem[f + 11]
        otro = AMA + AZU - yo
        if m.mem[otro] == 0:                                           # la cabeza del otro puede ir a cualquiera de sus vecinas
            x, y = m.mem[otro + 1], m.mem[otro + 2]
            for a, b in PASO:
                t[x + a, y + b] = max(t.get((x + a, y + b), 0), 3)
        return t

    @staticmethod
    def reparte(t, c, d, t0=0):
        """Desde la casilla c, yendo hacia d: a que casillas se llega, en cuantos pasos y desde cual."""
        visto, cola = {c: (t0, None)}, deque([(c, d)])
        while cola:
            q, d = cola.popleft()
            n = visto[q][0] + 1
            for k, (a, b) in enumerate(PASO):
                s = (q[0] + a, q[1] + b)
                if (d is None or (k - d) % 4 != 2) and s not in visto and t.get(s, 0) < n and 0 <= s[0] < 32 and 0 <= s[1] < 24:
                    visto[s] = (n, q)
                    cola.append((s, k))
        return visto

    def rumbo(self, f=AMA):
        """Hacia donde ir ahora: 0 arriba, 1 derecha, 2 abajo, 3 izquierda."""
        m = self.m
        yo, d = (m.mem[f + 1], m.mem[f + 2]), m.mem[f + 3]
        t = self.campo(f)
        cuerpo = self.cola(f)
        v = self.reparte(t, yo, d)
        comidas = [(m.mem[g + 10], m.mem[g + 9]) for g in (AMA, AZU)]
        metas = [PUERTA[f]] if self.largo(f) >= 60 else []
        metas += sorted((c for c in comidas if c in v), key=lambda c: v[c][0])

        def camino(v, c):
            r = [c]
            while v[r[-1]][1] is not None:
                r.append(v[r[-1]][1])
            return r[::-1]
        for c in metas:
            if c not in v or c == yo:
                continue
            r = camino(v, c)
            if c != PUERTA[f]:                                            # ¿se puede salir de ahi? hay que poder alcanzar la propia cola
                q = (cuerpo + r[1:])[-(len(cuerpo) + m.mem[f + 11] + 6):]
                u = {s: n - len(r) + 1 for s, n in t.items() if n > 9000}
                u.update({s: i + 1 for i, s in enumerate(q)})
                w = self.reparte(u, c, None)
                if len(w) < min(len(q) + 10, 150):
                    continue
            return PASO.index((r[1][0] - yo[0], r[1][1] - yo[1]))
        mejor = (0, d)                                                 # sin meta segura: por donde quede mas sitio
        for k, (a, b) in enumerate(PASO):
            c = (yo[0] + a, yo[1] + b)
            if (k - d) % 4 != 2 and t.get(c, 0) < 1:
                w = self.reparte(t, c, k, 1)
                mejor = max(mejor, (min(len(w), 200), max(n for n, _ in w.values()), k))
        return mejor[-1]

    def escena(self, tope=200000, para=None):
        """La escena entera con el piloto. Devuelve 1 choque, 2 sin cola, 3 ha salido."""
        m, vuelta, fin = self.m, *((VUELTA2, FIN2) if self.dos else (VUELTA, FIN))
        while m.hasta(vuelta, tope=2000) != vuelta:
            pass
        ult, tec = {}, {}
        for _ in range(tope):
            if m.mem[AMA] and (not self.dos or m.mem[AZU]):
                break
            for f, letras in ((AMA, TECLA),) + (((AZU, LETRA),) if self.dos else ()):
                c = (m.mem[f + 1], m.mem[f + 2])
                if c != ult.get(f) and m.mem[f + 31] == 0 and not m.mem[f]:
                    ult[f] = c
                    tec[f] = letras[self.rumbo(f)]
                    m.pulsa(*tec.values())
            self.mira()
            if para and para():
                return 0
            if m.hasta(vuelta, fin, tope=60) == fin:
                break
        m.pulsa()
        return m.mem[AMA]


def contrasena(n, clave="ABETTER"):
    p = Partida()
    m = p.m
    m.recupera(p.menu)
    m.pulsa("ctrl", "p")
    m.espera(3010)
    m.pulsa()
    p.anda(40)
    for t in (clave, str(n)):
        for c in t:
            m.pulsa(*(("shift",) if c.isalpha() else ()) + (c.lower(),))
            p.anda(5)
            m.pulsa()
            p.anda(7)
        p.foto = m.indices()
        m.pulsa("intro")
        p.anda(5)
        m.pulsa()
        p.anda(25)
    return p
