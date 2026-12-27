"""Малює силуети визначних місць для тла головного екрана.

Усі малюнки власні (прості фігури, без чужих фото й контурів).
Кожна країна має п'ять: по одному на рівні 0, A1, A2, B1, B2.

    python3 tools/landmarks/draw.py svg /tmp/lm      # лише SVG, щоб подивитися
    python3 tools/landmarks/draw.py webp assets/landmarks

У SVG чорне = суцільне, сіре = напівпрозоре, біле = прозоре. Для webp потрібні
node з playwright (Chromium) і Pillow: яскравість стає прозорістю, а колір
додає застосунок (lib/src/landmark.dart).
"""

import math
import os
import subprocess
import sys

W, H, GROUND = 900, 1200, 1120
K, D, M, L, O = '#000', '#444', '#888', '#c4c4c4', '#fff'


class Art:
    def __init__(self):
        self.s = []

    def raw(self, x):
        self.s.append(x)

    def rect(self, x, y, w, h, c=K, r=0):
        self.raw(f'<rect x="{x:.1f}" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}" rx="{r}" fill="{c}"/>')

    def poly(self, pts, c=K):
        self.raw('<polygon points="%s" fill="%s"/>' % (' '.join(f'{x:.1f},{y:.1f}' for x, y in pts), c))

    def circle(self, x, y, r, c=K):
        self.raw(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{r:.1f}" fill="{c}"/>')

    def ell(self, x, y, rx, ry, c=K):
        self.raw(f'<ellipse cx="{x:.1f}" cy="{y:.1f}" rx="{rx:.1f}" ry="{ry:.1f}" fill="{c}"/>')

    def path(self, d, c=K):
        self.raw(f'<path d="{d}" fill="{c}"/>')

    def line(self, d, w=4, c=K):
        self.raw(f'<path d="{d}" fill="none" stroke="{c}" stroke-width="{w}" stroke-linecap="round" stroke-linejoin="round"/>')

    def arch(self, x, y, w, h, c=O):
        """Кругла арка: x, y — лівий верх, h разом із дугою."""
        r = w / 2
        self.path(f'M{x:.1f} {y + h:.1f}V{y + r:.1f}A{r:.1f} {r:.1f} 0 0 1 {x + w:.1f} {y + r:.1f}V{y + h:.1f}Z', c)

    def gothic(self, x, y, w, h, c=O):
        k = min(w * .95, h)
        self.path(f'M{x:.1f} {y + h:.1f}V{y + k:.1f}Q{x:.1f} {y + k * .4:.1f} {x + w / 2:.1f} {y:.1f}'
                  f'Q{x + w:.1f} {y + k * .4:.1f} {x + w:.1f} {y + k:.1f}V{y + h:.1f}Z', c)

    def spire(self, x, base, w, h, c=K):
        self.poly([(x - w / 2, base), (x + w / 2, base), (x, base - h)], c)

    def teeth(self, x, y, w, n, h=16, c=K):
        s = w / (2 * n - 1)
        for i in range(n):
            self.rect(x + 2 * i * s, y - h, s, h + 1, c)

    def mirror(self, fn):
        fn()
        self.raw(f'<g transform="matrix(-1 0 0 1 {W} 0)">')
        fn()
        self.raw('</g>')

    def ground(self, c=M):
        self.path(f'M0 {GROUND}Q450 {GROUND - 14} 900 {GROUND}V{H}H0Z', c)

    def water(self, y=GROUND, c=L):
        self.rect(0, y, W, H - y, c)
        for i, x in enumerate((60, 330, 640, 180, 500, 760)):
            yy = y + 18 + 22 * (i // 3)
            self.line(f'M{x} {yy}q25 -10 50 0t50 0', 4, O)

    def tree(self, x, y, h, c=D):
        self.ell(x, y - h / 2, h * .16, h / 2, c)

    def fir(self, x, y, h, c=D):
        for i in range(3):
            self.spire(x, y - i * h * .22, h * (.5 - i * .1), h * .52, c)

    def sun(self, x, y, r=70):
        self.circle(x, y, r, L)

    def svg(self):
        return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}">'
                f'<rect width="{W}" height="{H}" fill="#fff"/>' + ''.join(self.s) + '</svg>')


# --- Велика Британія ---------------------------------------------------------

def big_ben(a):
    a.sun(720, 330)
    # Парламент праворуч
    a.rect(540, 850, 360, 280, D)
    for i in range(6):
        x = 570 + i * 60
        a.rect(x - 8, 815, 16, 60, D)
        a.spire(x, 816, 20, 40, D)
        for j in range(3):
            a.gothic(x + 14, 885 + j * 75, 14, 48, O)
            a.gothic(x + 34, 885 + j * 75, 14, 48, O)
    a.rect(340, 480, 220, 650)
    for x in (372, 410, 448, 486, 524):
        for j in range(5):
            a.gothic(x - 7, 510 + j * 120, 14, 92, O)
    a.rect(322, 300, 256, 184)
    a.rect(314, 292, 272, 14)
    a.rect(314, 474, 272, 14)
    a.circle(450, 390, 76, O)
    a.circle(450, 390, 66, L)
    for i in range(12):
        t = math.radians(i * 30)
        a.line(f'M{450 + 52 * math.sin(t):.1f} {390 - 52 * math.cos(t):.1f}L{450 + 62 * math.sin(t):.1f} {390 - 62 * math.cos(t):.1f}', 5)
    a.line('M450 390L450 340M450 390L484 410', 8)
    a.rect(344, 236, 212, 60)
    for i in range(6):
        a.gothic(356 + i * 33, 246, 22, 46, O)
    a.poly([(332, 238), (568, 238), (506, 150), (394, 150)])
    a.rect(398, 112, 104, 40)
    for i in range(4):
        a.gothic(406 + i * 24, 118, 15, 32, O)
    a.poly([(390, 114), (510, 114), (450, 8)])
    for x in (326, 574):
        a.spire(x, 300, 20, 60)
    # Береги й міст
    a.rect(0, 1010, 342, 22, D)
    for i in range(3):
        a.path(f'M{-10 + i * 118} 1120Q{49 + i * 118} 985 {108 + i * 118} 1120Z', L)
        a.rect(104 + i * 118, 1028, 14, 95, D)
    a.water()


def tower_bridge(a):
    a.sun(450, 330, 80)

    def half():
        # Ланцюг до берега
        a.path('M232 640Q150 850 0 880V900Q170 880 232 700Z', D)
        for x in (40, 80, 120, 160, 200):
            a.line(f'M{x} {885 - (x / 232) ** 3 * 130:.0f}V925', 4, D)
        a.rect(0, 920, 450, 22)
        a.rect(0, 860, 34, 270)
        a.rect(-6, 846, 46, 18)
        # Вежа
        a.rect(222, 520, 126, 520)
        a.rect(212, 512, 146, 14)
        a.rect(214, 640, 142, 10, O)
        a.rect(214, 770, 142, 10, O)
        for y in (545, 670):
            for x in (244, 276, 308):
                a.gothic(x, y, 18, 66 if y == 545 else 74, O)
        a.gothic(250, 800, 70, 122, O)
        a.poly([(236, 514), (334, 514), (285, 380)])
        a.rect(281, 350, 8, 40)
        for x in (222, 348):
            a.rect(x - 11, 470, 22, 60)
            a.spire(x, 472, 26, 62)
        # Бик у воді
        a.poly([(196, 1030), (374, 1030), (392, 1130), (178, 1130)], D)
        a.rect(340, 590, 112, 14)
        a.rect(340, 632, 112, 14)
        for x in range(352, 450, 24):
            a.line(f'M{x} 602L{x + 24} 634M{x + 24} 602L{x} 634', 4)
    a.mirror(half)
    a.water()


def stonehenge(a):
    a.sun(610, 640, 110)
    for x, y, w, h in ((120, 850, 34, 150), (196, 850, 34, 150), (690, 860, 32, 140), (760, 860, 32, 140), (430, 850, 34, 150), (500, 850, 34, 150)):
        a.rect(x, y, w, h, M, 6)
    a.rect(110, 826, 130, 28, M, 6)
    a.rect(682, 836, 120, 28, M, 6)
    a.rect(420, 826, 124, 28, M, 6)
    a.path('M0 985Q450 940 900 985V1200H0Z', M)
    for x, y, w, h in ((40, 760, 66, 320), (156, 752, 62, 330), (300, 720, 74, 370), (430, 720, 72, 372), (610, 756, 66, 326), (736, 760, 62, 322)):
        a.path(f'M{x + 8} {y}L{x + w - 5} {y + 4}L{x + w + 6} {y + h}L{x - 6} {y + h}Z')
    a.path('M22 704L236 698L240 754L18 764Z')
    a.path('M284 662L520 656L526 722L280 726Z')
    a.path('M594 704L816 700L820 760L590 760Z')
    a.path('M840 1090Q850 940 880 930L900 940V1100Z')
    a.path('M520 1100Q540 1050 600 1054Q650 1060 660 1104Z')
    for x in range(20, 900, 70):
        a.line(f'M{x} 1120l-6 -22M{x + 8} 1120l4 -26', 4, K)


def edinburgh(a):
    a.sun(170, 360)
    a.path('M0 1200V1080Q60 1040 90 960L130 900L160 800L210 770L230 700L300 680H640L690 720L730 800L780 850L800 960Q850 1030 900 1060V1200Z', D)
    for d in ('M210 780L190 900L230 980', 'M330 700L300 840L350 960L320 1080', 'M470 700L490 820L440 940L480 1060', 'M620 700L600 830L660 940L640 1070', 'M730 820L710 930L750 1030'):
        a.line(d, 6, M)
    a.rect(220, 560, 440, 145)
    a.teeth(220, 560, 440, 15)
    a.rect(260, 460, 110, 150)
    a.teeth(260, 460, 110, 4)
    a.rect(400, 420, 160, 190)
    a.poly([(390, 422), (570, 422), (540, 360), (420, 360)])
    a.rect(462, 300, 36, 66)
    a.spire(480, 302, 50, 60)
    a.rect(600, 500, 90, 220)
    a.teeth(600, 500, 90, 4)
    a.path('M150 780V640Q150 610 190 610H240V780Z')
    a.teeth(150, 616, 90, 4)
    for x in (280, 320, 420, 460, 500, 622, 652):
        a.rect(x, 490 if x < 400 else 450 if x < 600 else 540, 16, 34, O)
    for x in range(260, 640, 48):
        a.rect(x, 620, 14, 30, O)
    a.line('M315 460V350', 6)
    a.path('M318 352Q350 340 380 356V396Q350 380 318 392Z', D)
    a.path('M0 1150Q200 1060 450 1130T900 1110V1200H0Z', M)
    for x in (60, 150, 700, 790, 860):
        a.tree(x, 1150, 90, K)


def windsor(a):
    a.sun(720, 380)
    a.path('M180 1000Q260 830 330 810H570Q640 830 720 1000Z', M)
    a.rect(320, 520, 260, 300)
    a.rect(306, 500, 288, 34)
    a.teeth(306, 500, 288, 9, 22)
    a.rect(520, 440, 50, 80)
    a.teeth(520, 440, 50, 3, 14)
    a.line('M400 500V330', 6)
    a.path('M403 332Q440 316 480 336V390Q440 372 403 386Z', D)
    for x in (350, 410, 470, 530):
        a.gothic(x, 570, 22, 66, O)
        a.gothic(x, 690, 22, 66, O)
    a.rect(0, 900, 900, 230)
    a.teeth(0, 900, 900, 28, 18)
    for x, w, y in ((40, 110, 760), (730, 120, 740)):
        a.rect(x, y, w, 380)
        a.rect(x - 8, y - 6, w + 16, 20)
        a.teeth(x - 8, y - 6, w + 16, 5, 20)
        for yy in (800, 900):
            a.gothic(x + w / 2 - 11, yy, 22, 56, O)
    for x in (360, 480):
        a.rect(x, 850, 60, 280)
        a.teeth(x, 850, 60, 3, 18)
    a.gothic(424, 960, 52, 170, O)
    for x in (200, 260, 320, 580, 640, 700):
        a.rect(x, 960, 12, 50, O)
    a.ground()


# --- США ---------------------------------------------------------------------

def liberty(a):
    a.sun(180, 380)
    # П'єдестал
    a.poly([(250, 1130), (650, 1130), (620, 1050), (280, 1050)], D)
    a.poly([(320, 1052), (580, 1052), (556, 830), (344, 830)])
    a.rect(326, 812, 248, 24)
    a.rect(334, 1000, 232, 10, O)
    for i in range(4):
        a.arch(368 + i * 44, 880, 30, 90, O)
    # Мантія
    a.path('M372 814C366 700 372 600 392 520C396 470 402 440 424 424L500 420C530 432 540 470 540 520C556 620 560 720 552 814Z')
    # Складки
    for d in ('M410 800C404 700 416 600 440 520', 'M446 804C440 720 452 620 486 540', 'M486 804C486 730 494 660 516 590', 'M522 804C526 740 526 700 530 650', 'M406 540C440 560 490 540 520 480'):
        a.line(d, 6, L)
    # Піднята рука (її праворуч від нас ліворуч) і смолоскип
    a.path('M424 470C396 420 376 340 366 250L398 244C410 320 430 380 470 430Z')
    a.path('M360 300C350 330 380 420 420 470L440 440C410 400 400 340 398 300Z')
    a.poly([(352, 256), (412, 246), (404, 214), (362, 220)])
    a.rect(346, 200, 74, 18)
    a.path('M383 90C420 130 418 160 408 202H360C346 166 366 140 383 90Z', D)
    # Голова й корона
    a.rect(446, 388, 36, 46)
    a.ell(464, 356, 32, 42)
    a.path('M428 340Q464 312 500 340L498 326Q464 298 430 326Z')
    for i in range(7):
        t = math.radians(-66 + i * 22)
        x0, y0 = 464 + 30 * math.sin(t), 334 - 24 * math.cos(t)
        x1, y1 = 464 + 92 * math.sin(t), 334 - 86 * math.cos(t)
        nx, ny = 6 * math.cos(t), 6 * math.sin(t)
        a.poly([(x0 - nx, y0 - ny), (x0 + nx, y0 + ny), (x1, y1)])
    # Ліва рука з табличкою
    a.path('M520 440C560 470 580 520 570 560L520 580L500 540Z')
    a.poly([(536, 470), (590, 452), (616, 570), (560, 590)], D)
    a.water()


def golden_gate(a):
    a.sun(240, 330, 80)
    a.path('M0 1010Q120 900 260 950T560 960T900 900V1130H0Z', L)
    # Далека вежа
    a.rect(170, 690, 14, 330, M)
    a.rect(206, 690, 14, 330, M)
    for y in (700, 770, 840):
        a.rect(170, y, 50, 14, M)
    a.line('M0 900Q90 850 194 692Q330 960 620 330', 6, D)
    a.line('M620 330Q720 660 900 790', 10)
    for x in range(30, 170, 28):
        a.line(f'M{x} {900 - x * 1.0:.0f}V960', 3, M)
    for i in range(1, 15):
        t = i / 15
        x = (1 - t) ** 2 * 194 + 2 * t * (1 - t) * 330 + t * t * 620
        y = (1 - t) ** 2 * 692 + 2 * t * (1 - t) * 960 + t * t * 330
        a.line(f'M{x:.0f} {y:.0f}V{965 - (x / 900) * 60:.0f}', 3, D)
    for i in range(1, 8):
        t = i / 8
        x = (1 - t) ** 2 * 660 + 2 * t * (1 - t) * 740 + t * t * 900
        y = (1 - t) ** 2 * 420 + 2 * t * (1 - t) * 690 + t * t * 790
        a.line(f'M{x:.0f} {y:.0f}V900', 4)
    # Ближня вежа
    for x in (560, 660):
        a.poly([(x, 320), (x + 36, 320), (x + 44, 1130), (x - 8, 1130)])
        a.rect(x + 2, 300, 32, 24)
    for y, h in ((340, 46), (480, 44), (630, 42), (790, 40)):
        a.rect(560, y, 136, h)
        for i in range(4):
            a.rect(606 + i * 13, y + 10, 6, h - 20, O)
    a.poly([(0, 956), (900, 880), (900, 920), (0, 978)])
    a.line('M0 990L900 944', 6)
    for x in range(0, 900, 36):
        y1, y2 = 978 - x * .064, 990 - x * .051
        a.line(f'M{x} {y1:.0f}L{x + 18} {y2:.0f}L{x + 36} {y1 - 2:.0f}', 4)
    a.rect(536, 1080, 184, 50, D)
    a.water()


def capitol(a):
    a.sun(720, 330)
    a.rect(0, 860, 900, 180, D)
    a.rect(0, 846, 900, 18, D)
    for x in range(14, 900, 40):
        a.rect(x, 884, 12, 60, O)
        a.rect(x, 966, 12, 54, O)

    def half():
        a.rect(20, 800, 170, 240)
        a.poly([(10, 802), (200, 802), (105, 750)])
        for i in range(5):
            a.rect(36 + i * 31, 830, 14, 190, O)
    a.mirror(half)
    a.rect(270, 800, 360, 240)
    a.poly([(255, 804), (645, 804), (450, 730)])
    a.poly([(320, 794), (580, 794), (450, 748)], M)
    for i in range(9):
        a.rect(288 + i * 39.5, 830, 16, 190, O)
    a.rect(290, 680, 320, 74)
    a.rect(312, 560, 276, 124)
    a.rect(300, 552, 300, 14)
    for i in range(10):
        a.arch(322 + i * 26.4, 578, 16, 98, O)
    a.rect(332, 500, 236, 56)
    for i in range(9):
        a.rect(342 + i * 25, 512, 12, 32, O)
    a.path('M328 502C330 370 390 300 450 300S570 370 572 502Z')
    for dx in (-78, -40, 0, 40, 78):
        a.line(f'M{450 + dx} 494Q{450 + dx * .9:.0f} 380 {450 + dx * .3:.0f} 312', 5, L)
    a.rect(418, 236, 64, 70)
    for i in range(3):
        a.arch(424 + i * 19, 246, 13, 50, O)
    a.path('M412 238Q450 190 488 238Z')
    a.rect(443, 150, 14, 60)
    a.circle(450, 142, 11)
    for i in range(5):
        a.rect(240 - i * 26, 1036 + i * 18, 420 + i * 52, 19, D if i % 2 else K)
    a.ground()


def brooklyn(a):
    a.sun(700, 300)
    for x, w, h in ((0, 60, 230), (56, 50, 330), (110, 60, 190), (720, 60, 250), (776, 46, 390), (824, 76, 210), (170, 50, 280), (664, 50, 190)):
        a.rect(x, 1000 - h, w, h + 130, L)
    for k in range(9):
        a.line(f'M450 300L{40 * k - 10} 948', 3, D)
        a.line(f'M450 300L{910 - 40 * k} 948', 3, D)
    a.line('M0 790Q240 700 330 300', 10)
    a.line('M900 790Q660 700 570 300', 10)
    for x in range(20, 320, 34):
        a.line(f'M{x} {790 - (x / 330) ** 2.6 * 480:.0f}V948', 3)
        a.line(f'M{900 - x} {790 - (x / 330) ** 2.6 * 480:.0f}V948', 3)
    a.poly([(302, 1130), (598, 1130), (580, 300), (320, 300)])
    a.rect(304, 282, 292, 26)
    a.rect(316, 262, 268, 24)
    a.gothic(352, 420, 78, 526, O)
    a.gothic(470, 420, 78, 526, O)
    for y in range(340, 1120, 40):
        a.line(f'M326 {y}H344M556 {y}H574M436 {y + 20}H464', 4, L)
    a.rect(0, 944, 900, 30)
    for x in range(0, 900, 30):
        a.line(f'M{x} 942L{x + 15} 916L{x + 30} 942', 3)
    a.rect(280, 1060, 340, 70)
    a.water()


def canyon(a):
    a.sun(640, 330, 90)
    a.path('M0 560H150L170 610H330L350 660H520L540 610H700L720 570H900V1200H0Z', L)
    a.path('M0 640H90L110 720H210L232 800H360L380 860H560L580 780H690L712 700H900V1200H0Z', M)
    a.path('M0 720H60L82 820H150L176 920H290L320 1010H420L450 1200H0Z', D)
    a.path('M900 690H810L786 800H730L700 900H610L580 1000H520L470 1200H900Z', D)
    a.path('M0 860H40L64 960H120L150 1060H220L260 1200H0Z')
    a.path('M900 840H862L838 950H780L752 1050H690L650 1200H900Z')
    for y in (600, 650):
        a.line(f'M0 {y - 10}H{140 if y == 600 else 90}M{760 if y == 600 else 800} {y}H900', 6, O)
    for d in ('M0 770H70', 'M0 870H160', 'M0 960H290', 'M900 750H800', 'M900 860H720', 'M900 960H600'):
        a.line(d, 6, M)
    a.path('M448 1200C440 1130 470 1080 440 1020C430 980 450 940 460 880H476C470 940 470 980 474 1020C490 1080 476 1130 500 1200Z', O)
    a.path('M380 860V760H400V690H440V640H476V690H510V760H540V860Z', D)
    a.line('M400 760H510M386 810H536', 5, L)


# --- Німеччина ---------------------------------------------------------------

def brandenburg(a):
    a.sun(170, 360)
    a.rect(120, 560, 660, 60)
    a.rect(96, 616, 708, 26)
    a.rect(110, 642, 680, 44, D)
    for i in range(12):
        a.rect(130 + i * 55, 648, 26, 30, L)
    a.rect(104, 684, 692, 16)
    a.poly([(300, 562), (600, 562), (570, 500), (330, 500)])
    a.rect(320, 486, 260, 18)
    for i in range(6):
        x = 122 + i * 120
        a.poly([(x + 6, 716), (x + 50, 716), (x + 56, 1070), (x, 1070)])
        a.rect(x - 4, 698, 64, 20)
        a.rect(x - 8, 1068, 72, 20)
        a.line(f'M{x + 19} 730L{x + 17} 1060M{x + 37} 730L{x + 39} 1060', 4, L)

    def wing():
        a.rect(0, 830, 100, 300)
        a.poly([(-10, 832), (112, 832), (50, 780)])
        for i in range(3):
            a.rect(8 + i * 32, 862, 14, 226, O)
    a.mirror(wing)

    # Квадрига: четверо коней, колісниця, богиня з жезлом
    for i, x in enumerate((352, 402, 462, 512)):
        s = -1 if i < 2 else 1
        cx = x + 18
        a.path(f'M{cx - 17} 486V430Q{cx - 14} 408 {cx} 404Q{cx + 14} 408 {cx + 17} 430V486H{cx + 8}V446H{cx - 8}V486Z')
        a.poly([(cx - 10, 424), (cx + 10, 424), (cx + s * 8 + 6, 374), (cx + s * 8 - 6, 374)])
        a.line(f'M{cx + s * 8} 376L{cx + s * 20} 392', 12)
    a.path('M424 410Q450 380 476 410V440H424Z')
    a.path('M436 400Q430 350 450 330Q470 350 464 400Z')
    a.circle(450, 322, 11)
    a.path('M440 350Q400 320 392 362Q410 372 438 378Z', D)
    a.path('M460 350Q500 320 508 362Q490 372 462 378Z', D)
    a.line('M478 400V282', 5)
    a.circle(478, 270, 13)
    a.circle(478, 270, 6, O)
    a.rect(60, 1086, 780, 40)
    a.ground()


def cologne(a):
    a.sun(170, 300)
    a.rect(250, 700, 400, 430)

    def half():
        a.rect(232, 560, 170, 570)
        a.rect(250, 420, 134, 150)
        # Шпиль із прорізами
        a.poly([(258, 424), (376, 424), (326, 90), (308, 90)])
        a.rect(313, 60, 8, 40)
        a.line('M302 78H332', 6)
        for i in range(6):
            y = 392 - i * 46
            w = 34 - i * 5
            a.poly([(317, y - 34), (317 + w * .6, y), (317, y + 6), (317 - w * .6, y)], O)
        for x in (240, 394):
            a.rect(x - 9, 500, 18, 80)
            a.spire(x, 502, 26, 80)
        for x in (258, 376):
            a.rect(x - 7, 380, 14, 60)
            a.spire(x, 382, 20, 70)
        a.gothic(272, 446, 36, 108, O)
        a.gothic(326, 446, 36, 108, O)
        a.gothic(258, 600, 48, 170, O)
        a.gothic(328, 600, 48, 170, O)
        a.gothic(258, 800, 48, 150, O)
        a.gothic(328, 800, 48, 150, O)
        a.gothic(276, 1000, 80, 130, O)
        a.line('M282 600V770M352 600V770M282 800V950M352 800V950', 5)
        a.rect(120, 860, 116, 270, D)
        for x in (124, 180):
            a.rect(x - 6, 820, 12, 60, D)
            a.spire(x, 822, 18, 50, D)
        a.gothic(140, 920, 28, 150, O)
        a.gothic(190, 920, 28, 150, O)
    a.mirror(half)
    a.poly([(398, 704), (502, 704), (450, 590)])
    a.gothic(414, 730, 72, 200, O)
    a.line('M450 740V930M432 770V930M468 770V930', 5)
    a.poly([(396, 1000), (504, 1000), (450, 930)])
    a.gothic(414, 990, 72, 140, O)
    a.ground()


def neuschwanstein(a):
    a.path('M0 760L130 560L230 680L360 470L520 640L660 500L900 760V1200H0Z', L)
    a.path('M90 1200Q120 1020 230 960L300 900H640L720 960Q800 1020 830 1200Z', D)
    a.rect(300, 640, 270, 280)
    a.poly([(286, 644), (584, 644), (540, 540), (330, 540)])
    a.rect(560, 720, 120, 210)
    a.poly([(552, 724), (690, 724), (620, 650)])
    a.rect(220, 780, 100, 150)
    a.teeth(220, 780, 100, 5, 14)
    for x, y, w, h in ((560, 400, 58, 330), (270, 520, 50, 280), (660, 600, 44, 330), (430, 470, 40, 90), (206, 720, 36, 220)):
        a.rect(x, y, w, h)
        a.rect(x - 7, y - 4, w + 14, 16)
        a.spire(x + w / 2, y - 3, w + 18, w * 2.3)
        a.rect(x + w / 2 - 6, y + 30, 12, 30, O)
        if h > 250:
            a.rect(x + w / 2 - 6, y + 110, 12, 30, O)
    a.rect(574, 430, 30, 2)
    for i in range(5):
        for j in range(3):
            a.arch(336 + i * 46, 670 + j * 80, 22, 46, O)
    for x in (590, 630):
        a.arch(x, 770, 20, 44, O)
    a.path('M0 1200V1080Q120 1040 260 1100T560 1100T900 1070V1200Z', M)
    for x, h in ((40, 190), (120, 150), (200, 170), (290, 120), (610, 130), (700, 170), (780, 150), (860, 200)):
        a.fir(x, 1150, h, K)


def holstentor(a):
    a.sun(450, 240, 80)

    def half():
        a.path('M70 640H380V1130H50Z')
        a.rect(60, 628, 330, 20)
        a.poly([(66, 630), (384, 630), (225, 270)])
        a.rect(221, 236, 8, 50)
        a.circle(225, 232, 9)
        for y in (770, 900):
            a.rect(56, y, 330, 12, L)
        for i in range(5):
            a.gothic(90 + i * 57, 668, 32, 84, O)
            a.gothic(90 + i * 57, 800, 32, 80, O)
        for i in range(4):
            a.rect(112 + i * 62, 950, 20, 50, O)
    a.mirror(half)
    a.rect(370, 560, 160, 570)
    a.poly([(366, 562), (366, 500), (400, 500), (400, 450), (430, 450), (430, 400), (470, 400), (470, 450), (500, 450), (500, 500), (534, 500), (534, 562)])
    for x in (383, 450, 517):
        a.spire(x, 502 if x != 450 else 402, 20, 70)
    for i in range(3):
        a.gothic(390 + i * 44, 590, 28, 110, O)
        a.gothic(390 + i * 44, 730, 28, 90, O)
    a.arch(402, 930, 96, 200, O)
    a.ground()


def frauenkirche(a):
    a.sun(720, 300)
    a.rect(210, 760, 480, 370)
    a.rect(196, 744, 508, 22)
    a.poly([(330, 746), (570, 746), (450, 670)])

    def half():
        a.rect(196, 590, 84, 170)
        a.rect(188, 580, 100, 16)
        a.path('M196 582Q200 530 226 520V480H250V520Q276 530 280 582Z')
        a.spire(238, 484, 30, 60)
        a.arch(222, 620, 32, 100, O)
        a.arch(238, 810, 50, 130, O)
        a.arch(238, 980, 50, 100, O)
    a.mirror(half)
    a.arch(330, 800, 60, 200, O)
    a.arch(510, 800, 60, 200, O)
    a.arch(414, 800, 72, 160, O)
    a.arch(408, 1010, 84, 120, O)
    # Кам'яний дзвін
    a.path('M286 700C300 640 306 620 308 560C310 420 380 330 450 330S590 420 592 560C594 620 600 640 614 700Z')
    for dx in (-100, -50, 0, 50, 100):
        a.line(f'M{450 + dx * 1.3:.0f} 690Q{450 + dx * 1.2:.0f} 440 {450 + dx * .3:.0f} 340', 5, L)
    for x in (372, 438, 504):
        a.ell(x + 12, 540, 12, 20, O)
    a.rect(396, 240, 108, 96)
    a.rect(386, 326, 128, 16)
    for i in range(4):
        a.arch(404 + i * 25, 254, 17, 70, O)
    a.path('M392 242Q400 190 450 176Q500 190 508 242Z')
    a.rect(446, 110, 8, 70)
    a.circle(450, 150, 10)
    a.line('M434 122H466', 6)
    for x, w, h in ((0, 90, 210), (90, 80, 260), (730, 90, 250), (820, 80, 200)):
        a.rect(x, 1130 - h, w, h, M)
        a.poly([(x - 4, 1131 - h), (x + w + 4, 1131 - h), (x + w / 2, 1131 - h - 60)], M)
        for i in range(2):
            for j in range(2):
                a.rect(x + 16 + i * 36, 1150 - h + j * 70, 16, 34, O)
    a.ground()


# --- Франція -----------------------------------------------------------------

def eiffel(a):
    a.sun(700, 320)

    def edge(y):
        """Половина ширини вежі на висоті y."""
        pts = [(110, 5), (180, 12), (300, 22), (460, 42), (620, 70), (700, 88), (860, 150), (1000, 218), (1120, 290)]
        for (y0, w0), (y1, w1) in zip(pts, pts[1:]):
            if y <= y1:
                return w0 + (w1 - w0) * (y - y0) / (y1 - y0)
        return pts[-1][1]
    ys = list(range(130, 1121, 10))
    left = [(450 - edge(y), y) for y in ys]
    right = [(450 + edge(y), y) for y in ys]
    a.poly(left + right[::-1])
    # Ґрати: ромби, що ростуть донизу
    y = 200
    while y < 660:
        h = edge(y) * 1.05 + 8
        w = edge(y + h / 2) - 9
        if w > 6:
            for s in (-1, 1):
                a.poly([(450 + s * 4, y + 6), (450 + s * w, y + h / 2), (450 + s * 4, y + h - 6)], O)
        y += h
    # Просвіт між ногами
    a.path('M450 700L416 700Q396 800 372 850H528Q504 800 484 700Z', O)
    a.path('M302 1120C304 960 370 900 450 900S596 960 598 1120Z', O)
    for s in (-1, 1):
        for y0, y1 in ((715, 770), (775, 840), (925, 985), (990, 1050), (1055, 1115)):
            def inner(y):
                if y < 860:
                    return 34 + (y - 700) * .28
                t = max(0, min(1, (1120 - y) / 220))
                return 148 * math.sqrt(max(0, 1 - t * t))
            o0, o1, i0, i1 = edge(y0) - 10, edge(y1) - 10, inner(y0) + 10, inner(y1) + 10
            m = (y0 + y1) / 2
            c = (edge(m) - 10 + inner(m) + 10) / 2
            a.poly([(450 + s * o0, y0), (450 + s * i0, y0), (450 + s * c, m - 5)], O)
            a.poly([(450 + s * o1, y1), (450 + s * i1, y1), (450 + s * c, m + 5)], O)
    a.rect(348, 660, 204, 34)
    a.rect(270, 850, 360, 46)
    for i in range(16):
        a.arch(280 + i * 21.6, 862, 12, 26, O)
    a.rect(424, 170, 52, 20)
    a.rect(446, 40, 8, 100)
    a.ground()
    for x in (40, 110, 800, 870):
        a.ell(x, 1080, 48, 50, D)


def arc(a):
    a.sun(170, 340)
    a.rect(170, 560, 560, 560)
    a.rect(156, 540, 588, 26)
    a.rect(176, 470, 548, 74)
    a.rect(166, 456, 568, 20)
    for i in range(12):
        a.rect(190 + i * 44.5, 488, 28, 40, L)
    a.rect(156, 630, 588, 14, O)
    a.rect(170, 580, 560, 34, M)
    a.arch(330, 690, 240, 440, O)
    a.path('M350 1130V812A100 100 0 0 1 550 812V1130H534V812A84 84 0 0 0 366 812V1130Z', L)
    a.path('M430 690L438 650H462L470 690Z')
    for x in (196, 610):
        a.rect(x, 670, 100, 90, M)
        a.path(f'M{x + 6} 1060V880Q{x + 20} 820 {x + 50} 810Q{x + 80} 820 {x + 94} 880V1060Z', M)
        a.path(f'M{x + 26} 1060Q{x + 20} 930 {x + 50} 850Q{x + 80} 930 {x + 74} 1060Z', L)
        a.rect(x - 14, 1060, 128, 60)
    for x in (30, 90, 810, 870):
        a.rect(x - 5, 1050, 10, 80, D)
        a.circle(x, 1010, 52, D)
    a.ground()


def notre_dame(a):
    a.sun(730, 260)
    a.rect(446, 260, 8, 90)
    a.poly([(424, 610), (476, 610), (450, 200)])
    a.poly([(380, 704), (520, 704), (450, 590)], D)
    a.rect(240, 700, 420, 430)

    def half():
        a.rect(222, 470, 160, 660)
        a.rect(214, 460, 176, 16)
        for i in range(5):
            a.spire(226 + i * 38, 462, 16, 26)
        a.gothic(246, 510, 46, 190, O)
        a.gothic(312, 510, 46, 190, O)
        a.line('M269 530V700M335 530V700', 5)
        a.gothic(258, 790, 88, 100, O)
        a.line('M302 800V890', 6)
        a.gothic(250, 980, 104, 150, O)
        a.gothic(270, 1010, 64, 120, M)
    a.mirror(half)
    a.rect(214, 710, 472, 14)
    for i in range(21):
        a.gothic(222 + i * 22, 728, 12, 36, O)
    a.rect(214, 766, 472, 10)
    a.circle(450, 842, 58, O)
    for i in range(12):
        t = math.radians(i * 30)
        a.line(f'M{450 + 16 * math.cos(t):.1f} {842 + 16 * math.sin(t):.1f}L{450 + 54 * math.cos(t):.1f} {842 + 54 * math.sin(t):.1f}', 5)
    a.circle(450, 842, 18)
    a.circle(450, 842, 9, O)
    for i in range(18):
        a.arch(226 + i * 25.2, 916, 15, 42, O)
    a.gothic(388, 970, 124, 160, O)
    a.gothic(412, 1004, 76, 126, M)
    for x in (222, 386, 514, 678):
        a.rect(x - 8, 480, 16, 650)
    a.water()
    a.path('M0 1100Q100 1080 222 1110V1130H0ZM900 1100Q800 1080 678 1110V1130H900Z', D)
    for x in (50, 130, 770, 850):
        a.ell(x, 1040, 56, 66, D)


def mont_saint_michel(a):
    a.sun(170, 330)
    a.path('M90 1060Q160 960 250 930L330 800L400 700H520L600 800L680 930Q770 970 820 1060Z', D)
    a.rect(330, 640, 250, 130)
    a.rect(300, 720, 310, 100)
    a.poly([(360, 642), (560, 642), (530, 580), (390, 580)])
    a.rect(424, 450, 64, 140)
    a.rect(414, 444, 84, 14)
    a.poly([(424, 446), (488, 446), (456, 230)])
    a.line('M456 236V196', 6)
    a.circle(456, 194, 7)
    for x in (436, 460):
        a.arch(x, 480, 16, 70, O)
    for i in range(7):
        a.arch(320 + i * 40, 736, 20, 66, O)
    for i in range(6):
        a.arch(350 + i * 36, 660, 16, 46, O)
    for x in (304, 350, 560, 606):
        a.rect(x - 6, 630, 12, 100)
        a.spire(x, 632, 18, 44)
    for row, y in ((0, 900), (1, 975)):
        for i in range(9 + row * 2):
            x = 250 - row * 66 + i * 46 + (i % 2) * 6
            hh = 50 + (i * 7 % 3) * 12
            a.rect(x, y - hh + 50, 38, hh)
            a.poly([(x - 4, y - hh + 51), (x + 42, y - hh + 51), (x + 19, y - hh + 20)])
            a.rect(x + 12, y - hh + 64, 10, 14, O)
    a.rect(120, 1030, 670, 60)
    a.teeth(120, 1030, 670, 24, 12)
    for x in (120, 330, 560, 750):
        a.rect(x - 24, 1004, 60, 90)
        a.teeth(x - 24, 1004, 60, 3, 12)
    a.water(1085)


def pont_du_gard(a):
    a.sun(640, 330, 90)
    a.path('M0 640Q120 640 180 800L250 1130H0ZM900 600Q790 620 730 800L660 1130H900Z', L)
    # Нижній ярус
    a.rect(120, 860, 660, 270)
    for i in range(5):
        a.arch(142 + i * 126, 892, 104, 240, O)
    a.rect(110, 850, 680, 14)
    # Середній
    a.rect(30, 660, 840, 194)
    for i in range(7):
        a.arch(46 + i * 118, 686, 96, 166, O)
    a.rect(20, 650, 860, 14)
    # Верхній
    a.rect(0, 560, 900, 94)
    for i in range(25):
        a.arch(8 + i * 36, 582, 25, 70, O)
    a.rect(0, 536, 900, 28)
    a.path('M0 560H20V850H110V1130H0ZM900 560H880V850H790V1130H900Z', D)
    for x, r in ((30, 60), (100, 44), (800, 50), (870, 66)):
        a.circle(x, 1090, r, D)
    a.water()


# --- Іспанія -----------------------------------------------------------------

def sagrada(a):
    a.sun(150, 300)

    def tower(x, top, base, w, c=K):
        a.path(f'M{x - w} {base}C{x - w} {top + 230} {x - w * .55:.0f} {top + 110} {x - 9} {top + 40}H{x + 9}C{x + w * .55:.0f} {top + 110} {x + w} {top + 230} {x + w} {base}Z', c)
        a.circle(x, top + 28, 14, c)
        a.line(f'M{x} {top + 20}V{top - 10}M{x - 11} {top + 2}H{x + 11}', 6, c)
        y = top + 100
        while y < base - 60:
            k = min(1, (y - top) / 230)
            ww = w * (.35 + .5 * k)
            for d in (-.55, 0, .55):
                a.rect(x + d * ww - 4, y, 8, 24, O)
            y += 42
    # Далекі центральні вежі
    tower(450, 60, 800, 62, M)
    tower(330, 210, 800, 44, M)
    tower(570, 210, 800, 44, M)
    tower(280, 330, 860, 42)
    tower(620, 330, 860, 42)
    tower(385, 250, 860, 46)
    tower(515, 250, 860, 46)
    # Фасад
    a.path('M180 1130V960Q210 900 236 850H664Q690 900 720 960V1130Z')
    a.poly([(330, 870), (570, 870), (450, 690)])
    a.path('M450 720C478 760 490 800 490 850H410C410 800 422 760 450 720Z', O)
    a.line('M450 750V845M430 800H470', 7)
    for x, w, y in ((390, 120, 900), (240, 96, 960), (564, 96, 960)):
        a.gothic(x, y, w, 1130 - y, O)
        a.gothic(x + w * .2, y + 46, w * .6, 1130 - y - 46, M)
    for x in (210, 350, 550, 690):
        a.rect(x - 9, 880, 18, 250)
        a.spire(x, 884, 26, 80)
    for x in (60, 120, 780, 850):
        a.ell(x, 1070, 46, 60, D)
    a.ground()


def alhambra(a):
    a.path('M0 640L110 520L200 590L330 400L450 540L560 440L690 580L790 500L900 620V1200H0Z', L)
    a.path('M0 1200V1000Q200 900 450 920T900 960V1200Z', D)
    a.rect(60, 800, 780, 150)
    a.teeth(60, 800, 780, 30, 14)
    for x, y, w in ((90, 690, 90), (230, 740, 70), (370, 600, 160), (590, 720, 80), (720, 660, 110)):
        a.rect(x, y, w, 950 - y)
        a.teeth(x, y, w, max(4, w // 18), 16)
        n = 3 if w > 120 else 2
        for i in range(n):
            s = w / n
            a.arch(x + s * i + s / 2 - 10, y + 40, 20, 46, O)
    a.rect(290, 760, 90, 180)
    a.poly([(282, 764), (388, 764), (370, 726), (300, 726)])
    a.poly([(520, 764), (600, 764), (590, 730), (530, 730)])
    for x in range(110, 830, 60):
        a.rect(x, 870, 10, 26, O)
    a.path('M0 1200V1060Q150 1010 330 1060T640 1050T900 1040V1200Z', M)
    for x, h in ((40, 240), (110, 180), (200, 200), (300, 150), (560, 160), (650, 220), (740, 170), (850, 250)):
        a.tree(x, 1110, h, K)


def segovia(a):
    a.sun(200, 330)
    a.path('M0 1000Q200 940 400 990T900 950V1200H0Z', L)
    a.rect(0, 470, 900, 34)
    a.rect(0, 500, 900, 190)
    a.rect(0, 690, 900, 440)
    for i in range(9):
        x = -34 + i * 110
        a.arch(x, 528, 74, 164, O)
        a.arch(x - 2, 722, 78, 420, O)
        a.rect(x + 74, 690, 38, 12)
        a.rect(x + 72, 850, 42, 10)
        a.rect(x + 70, 1000, 46, 10)
    for i in range(9):
        for j in range(8):
            a.line(f'M{42 + i * 110} {740 + j * 48}H{72 + i * 110}', 3, L)
    a.rect(0, 690, 900, 16)
    a.rect(0, 1080, 900, 60, M)
    for x, w, h in ((0, 120, 120), (160, 110, 90), (640, 120, 100), (780, 120, 130)):
        a.rect(x, 1130 - h, w, h, D)
        a.poly([(x - 6, 1131 - h), (x + w + 6, 1131 - h), (x + w / 2, 1131 - h - 40)], D)
    a.ground()


def windmills(a):
    a.sun(170, 330, 90)
    a.path('M0 1010Q240 860 480 960T900 880V1200H0Z', L)

    def mill(x, base, k, ang, c):
        w, h = 86 * k, 270 * k
        a.poly([(x - w, base), (x + w, base), (x + w * .86, base - h), (x - w * .86, base - h)], c)
        a.poly([(x - w, base - h), (x + w, base - h), (x, base - h - 110 * k)], c)
        a.rect(x - 20 * k, base - 80 * k, 40 * k, 80 * k, O)
        for d in (-.45, .45):
            a.rect(x + d * w - 8 * k, base - h + 50 * k, 16 * k, 22 * k, O)
        cy = base - h - 22 * k
        for i in range(4):
            t = math.radians(ang + i * 90)
            ux, uy = math.sin(t), -math.cos(t)
            nx, ny = -uy, ux
            r = 230 * k

            def p(u, v):
                return x + ux * u + nx * v, cy + uy * u + ny * v
            a.poly([p(40 * k, -4 * k), p(r, -4 * k), p(r, 44 * k), p(40 * k, 44 * k)], c)
            for j in range(5):
                u0 = 48 * k + j * 36 * k
                a.poly([p(u0, 4 * k), p(u0 + 28 * k, 4 * k), p(u0 + 28 * k, 37 * k), p(u0, 37 * k)], O)
            a.line('M%.1f %.1fL%.1f %.1f' % (x, cy, *p(r, 0)), 9 * k, c)
        a.circle(x, cy, 15 * k, c)
    mill(700, 900, .62, 30, M)
    mill(130, 960, .56, 12, M)
    a.path('M0 1090Q300 960 560 1050T900 1060V1200H0Z', M)
    mill(420, 1060, 1.25, 38, K)
    a.path('M0 1140Q300 1060 560 1090T900 1120V1200H0Z', D)


def plaza_espana(a):
    a.sun(450, 330, 90)

    def half():
        a.rect(88, 480, 84, 650)
        a.rect(78, 470, 104, 16)
        a.rect(78, 640, 104, 14)
        a.rect(96, 380, 68, 96)
        a.rect(88, 372, 84, 14)
        a.path('M96 374Q100 320 130 310Q160 320 164 374Z')
        a.rect(118, 260, 24, 56)
        a.spire(130, 264, 34, 80)
        a.arch(112, 400, 36, 70, O)
        a.arch(110, 510, 40, 110, O)
        a.arch(114, 690, 32, 70, O)
        for x in (88, 172):
            a.spire(x, 474, 18, 50)
        # Крило півколом
        a.path('M172 800Q300 760 360 756V1130H172Z')
        for i in range(5):
            y = 830 - i * 9
            a.arch(182 + i * 36, y, 24, 90, O)
            a.arch(182 + i * 36, y + 130, 24, 130, O)
        a.line('M172 800Q300 760 360 756', 12)
        a.line('M172 940Q300 910 360 906', 8)
        a.rect(0, 860, 90, 270, D)
        a.arch(20, 920, 40, 100, O)
    a.mirror(half)
    a.rect(350, 640, 200, 490)
    a.rect(338, 630, 224, 18)
    a.poly([(350, 634), (550, 634), (450, 560)])
    a.circle(450, 608, 15, O)
    for x in (352, 548):
        a.rect(x - 14, 570, 28, 70)
        a.spire(x, 574, 34, 60)
    for i in range(3):
        a.arch(368 + i * 60, 680, 44, 130, O)
        a.arch(368 + i * 60, 880, 44, 250, O)
    a.rect(338, 840, 224, 14)
    a.path(f'M0 1090Q450 1050 900 1090V{H}H0Z', M)
    a.path('M120 1200Q450 1040 780 1200H740Q450 1080 160 1200Z', D)


# --- Італія ------------------------------------------------------------------

def colosseum(a):
    a.sun(700, 330)
    # Внутрішнє кільце видно праворуч, де зовнішня стіна зламана
    a.path('M60 1100V600Q60 560 130 540Q360 480 560 530L590 610L640 640L660 720Q800 740 850 780V1100Q450 1170 60 1100Z')
    def row(y, h, n, w, bend, x0, x1, c=O):
        for i in range(n):
            t = (i + .5) / n
            x = x0 + (x1 - x0) * t
            u = (x - 450) / 400
            k = math.sqrt(max(.12, 1 - u * u * .85))
            yy = y - bend * u * u
            a.arch(x - w * k / 2, yy, w * k, h, c)
    row(940, 130, 13, 46, 34, 70, 840)
    row(800, 104, 13, 44, 26, 70, 840)
    row(664, 96, 10, 42, 16, 70, 650)
    for i in range(9):
        a.rect(100 + i * 56, 574 - 14 * math.sin(i / 8 * math.pi), 16, 26, O)
    a.line('M60 906Q450 960 850 906', 9, M)
    a.line('M60 772Q450 812 850 790', 9, M)
    a.line('M60 634Q340 656 640 648', 9, M)
    a.path('M560 530L590 610L640 640L660 720L700 726L690 660L640 600L620 560Z', M)
    a.ground()
    for x in (30, 880):
        a.rect(x - 5, 960, 10, 170, D)
        a.ell(x, 930, 60, 34, D)


def pisa(a):
    a.sun(720, 300)
    # Собор позаду
    a.rect(560, 900, 340, 230, M)
    a.poly([(550, 904), (900, 904), (900, 850), (600, 850)], M)
    a.path('M720 852Q730 760 800 740Q870 760 880 852Z', M)
    a.rect(794, 710, 12, 40, M)
    for i in range(8):
        a.arch(574 + i * 42, 950, 24, 150, O)
    a.raw('<g transform="rotate(5 400 1130)">')
    a.rect(290, 960, 220, 180)
    for i in range(5):
        a.arch(300 + i * 42, 990, 30, 140, M)
    a.rect(278, 948, 244, 16)
    for j in range(6):
        y = 948 - (j + 1) * 104
        a.rect(300, y, 200, 104)
        a.rect(282, y - 2, 236, 13)
        a.rect(286, y + 10, 228, 94, D)
        for i in range(8):
            k = math.sin((i + .5) / 8 * math.pi)
            w = 13 + 10 * k
            x = 400 - 108 * math.cos((i + .5) / 8 * math.pi)
            a.arch(x - w / 2, y + 24, w, 74, O)
    a.rect(318, 236, 164, 90)
    a.rect(306, 226, 188, 14)
    for i in range(5):
        a.arch(328 + i * 31, 250, 20, 68, O)
    a.line('M400 226V150', 5)
    a.path('M402 152Q430 142 456 156V186Q430 172 402 182Z', D)
    a.raw('</g>')
    a.ground()
    for x, h in ((60, 230), (130, 170), (220, 130)):
        a.tree(x, 1130, h, D)


def rialto(a):
    a.sun(450, 330, 90)

    def houses():
        for x, w, h in ((0, 90, 520), (90, 80, 430)):
            a.rect(x, 1130 - h, w, h, M)
            a.rect(x - 4, 1124 - h, w + 8, 14, M)
            for i in range(2):
                for j in range(5 if h > 500 else 4):
                    a.gothic(x + 16 + i * 34, 1150 - h + j * 86, 20, 50, O)
    a.mirror(houses)
    a.path('M20 1130V960L340 740H560L880 960V1130H760Q720 900 450 900T140 1130Z')
    a.path('M10 966L340 736H560L890 966V946L564 712H336L10 946Z')

    def arcade():
        for i in range(6):
            x = 96 + i * 42
            y = 868 - i * 29
            a.path(f'M{x - 8} {y + 40}V{y - 72}L{x + 34} {y - 101}V{y + 11}Z')
            a.arch(x, y - 66, 24, 64, O)
        a.path('M80 800L346 616V596L74 784Z')
    a.mirror(arcade)
    a.rect(368, 560, 164, 170)
    a.poly([(352, 564), (548, 564), (450, 490)])
    a.arch(402, 596, 96, 134, O)
    # Гондола
    a.water()
    a.path('M250 1118Q210 1100 214 1050L226 1052Q226 1090 270 1098H470Q530 1094 560 1040L572 1044Q556 1120 490 1134H290Q262 1132 250 1118Z')
    a.line('M500 1096V1000M496 1010L590 1130', 7)
    a.circle(500, 984, 12)
    a.path('M486 1000H514L518 1060H482Z')
    a.ell(500, 976, 22, 5)


def milan(a):
    a.sun(160, 300)

    def body(x):
        """Верх фасаду: східчастий трикутник."""
        return 560 + abs(x - 450) * .72
    pts = [(120, 1130)] + [(x, body(x)) for x in range(120, 781, 30)] + [(780, 1130)]
    a.poly(pts)
    xs = [120, 230, 340, 450, 560, 670, 780]
    for x in xs:
        t = body(x)
        a.rect(x - 14, t - 50, 28, 1130 - t + 50)
        a.spire(x, t - 48, 34, 120)
        a.rect(x - 2, t - 190, 4, 40)
    for x in range(148, 780, 28):
        if all(abs(x - q) > 20 for q in xs):
            a.spire(x, body(x) + 4, 13, 54)
    # Тибуріо з Мадонніною
    a.rect(424, 330, 52, 190, D)
    a.poly([(412, 336), (488, 336), (450, 120)], D)
    a.circle(450, 112, 9, D)
    a.line('M450 104V80', 6, D)
    for s in (-1, 1):
        a.rect(450 + s * 62 - 8, 420, 16, 120, D)
        a.spire(450 + s * 62, 424, 22, 90, D)
    for x, w, y in ((397, 106, 960), (260, 60, 1000), (580, 60, 1000), (150, 56, 1020), (694, 56, 1020)):
        a.gothic(x, y, w, 1130 - y, O)
        a.gothic(x + w * .18, y + 24, w * .64, 1130 - y - 24, M)
    a.gothic(404, 680, 92, 200, O)
    a.line('M450 700V880M427 730V880M473 730V880', 5)
    for x in (264, 584):
        a.gothic(x, 800, 52, 140, O)
        a.line(f'M{x + 26} 815V940', 5)
    for x in (156, 704):
        a.gothic(x, 870, 40, 110, O)
    a.rect(90, 1106, 720, 26)
    a.ground()


def florence(a):
    a.sun(720, 250)
    a.rect(330, 860, 570, 270)
    a.poly([(560, 864), (900, 864), (900, 800), (600, 800)])
    a.rect(330, 700, 330, 180)
    a.rect(318, 690, 354, 18)
    for x in (366, 480, 594):
        a.circle(x + 8, 780, 28, O)
        a.circle(x + 8, 780, 14, M)
    # Купол Брунеллескі
    a.path('M330 692C334 520 420 380 495 370S656 520 660 692Z')
    for dx in (-110, -50, 50, 110):
        a.line(f'M{495 + dx * 1.15:.0f} 688Q{495 + dx * 1.0:.0f} 490 {495 + dx * .2:.0f} 376', 9, O)
    a.rect(468, 290, 54, 86)
    a.rect(456, 366, 78, 14)
    for x in (475, 499):
        a.arch(x, 304, 16, 58, O)
    a.spire(495, 294, 68, 66)
    a.circle(495, 220, 13)
    a.line('M495 208V180M486 190H504', 5)
    for x in (370, 470, 570, 690, 780):
        a.arch(x, 920, 44, 130, O)
    a.path('M680 864Q684 760 740 740Q796 760 800 864Z')
    # Дзвіниця Джотто
    a.rect(110, 400, 150, 730)
    a.rect(98, 384, 174, 24)
    for y in (560, 720, 870, 980):
        a.rect(104, y, 162, 10, L)
    a.gothic(152, 430, 66, 116, O)
    a.line('M174 445V546M196 445V546', 5)
    for y in (590, 744):
        a.gothic(128, y, 44, 110, O)
        a.gothic(198, y, 44, 110, O)
        a.line(f'M150 {y + 14}V{y + 110}M220 {y + 14}V{y + 110}', 5)
    for x in (130, 180, 226):
        a.poly([(x + 6, 900), (x + 20, 924), (x + 6, 948), (x - 8, 924)], O)
    for x in (110, 260):
        a.rect(x - 9, 400, 18, 730)
    a.ground()


ALL = {
    'uk': [big_ben, tower_bridge, stonehenge, edinburgh, windsor],
    'usa': [liberty, golden_gate, capitol, brooklyn, canyon],
    'de': [brandenburg, cologne, neuschwanstein, holstentor, frauenkirche],
    'fr': [eiffel, arc, notre_dame, mont_saint_michel, pont_du_gard],
    'es': [sagrada, alhambra, segovia, windmills, plaza_espana],
    'it': [colosseum, pisa, rialto, milan, florence],
}
LEVELS = ['0', 'a1', 'a2', 'b1', 'b2']

SHOT = r'''
const {chromium} = require('playwright');
const fs = require('fs');
(async () => {
  const b = await chromium.launch();
  const p = await b.newPage({viewport: {width: %d, height: %d}});
  for (const f of process.argv.slice(2)) {
    await p.setContent('<body style="margin:0">' + fs.readFileSync(f, 'utf8') + '</body>');
    await p.screenshot({path: f.replace(/svg$/, 'png')});
  }
  await b.close();
})();
''' % (W, H)


def main():
    kind, out = sys.argv[1], sys.argv[2]
    tmp = out if kind == 'svg' else '/tmp/landmarks'
    os.makedirs(tmp, exist_ok=True)
    files = []
    for ed, arts in ALL.items():
        for lv, fn in zip(LEVELS, arts):
            a = Art()
            fn(a)
            f = f'{tmp}/{ed}_{lv}.svg'
            with open(f, 'w') as h:
                h.write(a.svg())
            files.append(f)
    js = f'{tmp}/shot.js'
    with open(js, 'w') as h:
        h.write(SHOT)
    subprocess.run(['node', js, *files], check=True)
    if kind != 'webp':
        return
    from PIL import Image, ImageOps
    for f in files:
        ed, lv = os.path.basename(f)[:-4].split('_')
        alpha = ImageOps.invert(Image.open(f[:-3] + 'png').convert('L')).resize((720, 960), Image.LANCZOS)
        im = Image.new('RGBA', alpha.size, (255, 255, 255, 0))
        im.putalpha(alpha)
        os.makedirs(f'{out}/{ed}', exist_ok=True)
        # exact: колір прозорих точок лишається білим, краї без облямівки.
        im.save(f'{out}/{ed}/{lv}.webp', quality=80, alpha_quality=80, method=6, exact=True)


if __name__ == '__main__':
    main()
