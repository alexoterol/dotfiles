#!/usr/bin/env python3
"""ASCII black hole, ray-traced in the Schwarzschild metric, gruvbox palette.

Every character is one light ray, bent by gravity (G = c = M = 1) until it hits
the accretion disk, falls past the horizon or escapes to the stars.

  ./blackhole.py > blackhole.svg
  rsvg-convert -w 2732 -h 1536 blackhole.svg -o blackhole.png
"""
import math
import random
from html import escape

W, H = 2732, 1536              # 2x of a 1366x768 panel
CW, CH = 12, 20                # character cell
COLS, ROWS = W // CW + 1, H // CH + 1
CAM_R, TILT = 42.0, math.radians(8)    # camera distance, height above the disk
ROLL = math.radians(-14)
FOV = 0.62
R_IN, R_OUT = 5.2, 17.0
RAMP = ".,:;-~=+*xoXO#%@"
BG = "#1d2021"
# cold -> hot
HEAT = ["#3c3836", "#504945", "#7c4a1e", "#af3a03", "#d65d0e", "#fe8019", "#fabd2f", "#fbf1c7"]

# sub-cell rays, so the thin photon ring doesn't break up
SUB = [(i, j) for i in (-.25, .25) for j in (-.375, -.125, .125, .375)]

random.seed(42)


def accel(p, h2):
    r2 = p[0] ** 2 + p[1] ** 2 + p[2] ** 2
    k = -3.0 * h2 / (r2 * r2 * math.sqrt(r2))
    return [c * k for c in p]


def disk(x, z, d):
    """Brightness where a ray with direction d crosses the disk plane."""
    r = math.hypot(x, z)
    if not R_IN < r < R_OUT:
        return 0.0
    t = (r - R_IN) / (R_OUT - R_IN)
    glow = (1 - t) ** 1.5 * min(1, (r - R_IN) / 0.5)
    phi = math.atan2(z, x)
    rings = 0.78 + 0.22 * math.sin(r * 4.2 + 1.3 * math.sin(phi * 2 + r * .5))
    v = 1 / math.sqrt(r)       # orbital speed -> doppler beaming
    n = math.sqrt(sum(c * c for c in d))
    toward = -(-z / r * d[0] + x / r * d[2]) / n
    return glow * rings * (1 / (1 - v * toward)) ** 2.6 * 1.15


def trace(u, v):
    u, v = u * math.cos(ROLL) - v * math.sin(ROLL), u * math.sin(ROLL) + v * math.cos(ROLL)
    p = [0.0, CAM_R * math.sin(TILT), -CAM_R * math.cos(TILT)]
    c, s = math.cos(TILT), math.sin(TILT)
    n = math.sqrt(u * u + v * v + 1)
    d = [u / n, (v * c - s) / n, (v * s + c) / n]
    cx = (p[1] * d[2] - p[2] * d[1], p[2] * d[0] - p[0] * d[2], p[0] * d[1] - p[1] * d[0])
    h2 = sum(q * q for q in cx)
    light = 0.0
    for _ in range(900):
        r = math.sqrt(sum(q * q for q in p))
        if r < 2.02:
            return light
        if r > CAM_R + 6:
            break
        dt = max(0.03, min(0.05 * r, 1.0))
        a = accel(p, h2)
        mid = [d[i] + a[i] * dt / 2 for i in range(3)]
        q = [p[i] + mid[i] * dt for i in range(3)]
        a = accel(q, h2)
        d = [mid[i] + a[i] * dt / 2 for i in range(3)]
        if p[1] * q[1] < 0:
            f = p[1] / (p[1] - q[1])
            light += disk(p[0] + f * (q[0] - p[0]), p[2] + f * (q[2] - p[2]), d)
        p = q
    return light


print(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}">')
print(f'<rect width="{W}" height="{H}" fill="{BG}"/>')
print('<g font-family="JetBrainsMono Nerd Font, Adwaita Mono, monospace" font-size="19" '
      'font-weight="bold" text-anchor="middle">')
for row in range(ROWS):
    for col in range(COLS):
        x, y = (col + .5) * CW, (row + .5) * CH
        light = 0.0
        for i, j in SUB:
            light += trace((x + i * CW - W / 2) / W * 2 * FOV, (H / 2 - y - j * CH) / W * 2 * FOV) / len(SUB)
        if light > 0.015:
            b = 1 - math.exp(-1.7 * light)
            ch = RAMP[min(len(RAMP) - 1, int(b ** .8 * len(RAMP)))]
            color = HEAT[min(len(HEAT) - 1, int(b ** .9 * len(HEAT)))]
        elif math.hypot(x - W / 2, y - H / 2) > 480 and not (x > W - 760 and y > H - 120) and random.random() < 0.012:
            ch, color = random.choice("..··+*"), random.choice(["#504945", "#665c54", "#928374", "#458588"])
        else:
            continue
        print(f'<text x="{x:.0f}" y="{y + 6:.0f}" fill="{color}">{escape(ch)}</text>')
print('</g>')
print(f'<text x="{W - 72}" y="{H - 64}" text-anchor="end" font-family="JetBrainsMono Nerd Font, Adwaita Mono, monospace" '
      'font-size="24" fill="#7c6f64">ds² = −(1−2M/r)dt² + (1−2M/r)⁻¹dr² + r²dΩ²</text>')
print('</svg>')
