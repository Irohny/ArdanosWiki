#!/usr/bin/env python3
"""Erzeugt die PNG-Ornamente für das Grimoire-Design.

Gradienten (Statblock-Kanten, verlaufende Linien) liefert Typst 0.15
nativ über das `gradient`-Modul. Als PNG werden nur das Wachssiegel
und die Eckornamente erzeugt, weil sie eine unregelmäßige Form
bzw. Liniengeometrie haben. Reine Standardbibliothek.
"""

import math
import struct
import zlib
from pathlib import Path

ASSETS = Path(__file__).resolve().parent.parent / "assets"


# ---------- PNG-Grundlagen ----------

def write_png(pfad: Path, breite: int, hoehe: int, pixel):
    """pixel: Liste von Zeilen, jede Zeile = flache bytestring-fähige RGBA."""

    def chunk(typ, daten):
        c = typ + daten
        return struct.pack(">I", len(daten)) + c + struct.pack(">I", zlib.crc32(c) & 0xFFFFFFFF)

    roh = b"".join(b"\x00" + bytes(zeile) for zeile in pixel)
    ihdr = struct.pack(">IIBBBBB", breite, hoehe, 8, 6, 0, 0, 0)
    daten = (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", ihdr)
        + chunk(b"IDAT", zlib.compress(roh, 9))
        + chunk(b"IEND", b"")
    )
    pfad.write_bytes(daten)


def farbe(hexzahl: str):
    return tuple(int(hexzahl[i:i + 2], 16) for i in (1, 3, 5))


def lerp(a, b, t):
    t = max(0.0, min(1.0, t))
    return tuple(int(round(a[i] + (b[i] - a[i]) * t)) for i in range(3))


# ---------- Ornamente ----------

def _bogen(cx, cy, r, theta_a, theta_b, schritte=12):
    punkte = []
    for i in range(schritte + 1):
        t = theta_a + (theta_b - theta_a) * i / schritte
        punkte.append((cx + r * math.cos(t), cy + r * math.sin(t)))
    return punkte


def _dist_seg(x, y, ax, ay, bx, by):
    vx, vy = bx - ax, by - ay
    wx, wy = x - ax, y - ay
    l2 = vx * vx + vy * vy
    t = 0.0 if l2 == 0 else max(0.0, min(1.0, (wx * vx + wy * vy) / l2))
    return math.hypot(ax + t * vx - x, ay + t * vy - y)


def _eckenlinie():
    """Doppelte L-Linie mit Punkt (30×30-Raum des dndiety-Designs)."""
    auen = [(3, 28), (3, 10)] + _bogen(10, 10, 7, math.pi, -math.pi / 2) + [(10, 3), (28, 3)]
    innen = [(7, 28), (7, 12)] + _bogen(12, 12, 5, math.pi, -math.pi / 2) + [(12, 7), (28, 7)]
    rgb = farbe("#b8913f")
    out = 60  # Zielauflösung (px)
    ss = 4  # Supersampling
    n = out * ss
    f = n / 30.0

    def deckung(x30, y30):
        best = 0.0
        for poly in (auen, innen):
            for (ax, ay), (bx, by) in zip(poly, poly[1:]):
                d = _dist_seg(x30, y30, ax, ay, bx, by)
                best = max(best, max(0.0, min(1.0, (0.7 - d) / 0.4 + 0.5)))
        d_kreis = math.hypot(x30 - 10, y30 - 10)
        best = max(best, max(0.0, min(1.0, (2.2 - d_kreis) / 0.4 + 0.5)))
        return best

    roh = [[0.0] * n for _ in range(n)]
    for sy in range(n):
        for sx in range(n):
            x30 = (sx + 0.5) / f
            y30 = (sy + 0.5) / f
            roh[sy][sx] = deckung(x30, y30)

    # box-downscale
    aus = []
    for by_ in range(out):
        zeile = []
        for bx_ in range(out):
            s = 0.0
            for dy in range(ss):
                for dx in range(ss):
                    s += roh[by_ * ss + dy][bx_ * ss + dx]
            a = int(round(255 * (s / (ss * ss))))
            zeile += (rgb[0], rgb[1], rgb[2], a)
        aus.append(zeile)
    return out, out, aus


def _siegel():
    """Wachssiegel: unregelmäßiger Blob mit radialer Schattierung."""
    n = 160
    cx, cy, r0 = 80.0, 82.0, 58.0
    hell, dunkel = farbe("#d0543a"), farbe("#7a150a")
    lx, ly = 60.0, 58.0

    px = []
    for y in range(n):
        zeile = []
        for x in range(n):
            dx, dy = x - cx, y - cy
            d = math.hypot(dx, dy)
            theta = math.atan2(dy, dx)
            r = r0 * (1 + 0.045 * math.sin(3 * theta + 0.8) + 0.035 * math.cos(5 * theta + 2.1))
            cov = max(0.0, min(1.0, (r - d) + 0.5))
            if cov <= 0:
                zeile += (0, 0, 0, 0)
                continue
            t = math.hypot(x - lx, y - ly) / 130.0
            c = lerp(hell, dunkel, t)
            zeile += (c[0], c[1], c[2], int(round(255 * cov)))
        px.append(zeile)
    return n, n, px


def _spiegeln_h(zeilen):
    """Horizontal spiegeln — Pixel für Pixel, nicht Byte für Byte
    (Zeilen sind flache RGBA-Bytefolgen; ein einfaches row[::-1]
    verrutscht die Bytefelder und ergibt falsche Farben)."""
    aus = []
    for row in zeilen:
        pixel = [row[i:i + 4] for i in range(0, len(row), 4)]
        pixel.reverse()
        aus.append([v for p in pixel for v in p])
    return aus


def main():
    ASSETS.mkdir(exist_ok=True)
    b, h, ecke = _eckenlinie()
    write_png(ASSETS / "ecke_links_oben.png", b, h, ecke)
    write_png(ASSETS / "ecke_rechts_oben.png", b, h, _spiegeln_h(ecke))
    write_png(ASSETS / "ecke_links_unten.png", b, h, ecke[::-1])
    write_png(ASSETS / "ecke_rechts_unten.png", b, h, _spiegeln_h(ecke[::-1]))

    sb, sh, siegel = _siegel()
    write_png(ASSETS / "siegel.png", sb, sh, siegel)
    print(f"Ornamente erzeugt in {ASSETS}")


if __name__ == "__main__":
    main()
