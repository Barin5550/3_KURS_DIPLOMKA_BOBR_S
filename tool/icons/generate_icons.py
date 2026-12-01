"""Генерация иконок приложения «Маршрут» для всех платформ.

Рисует тот же логотип, что и виджет AppLogo (lib/presentation/widgets/common.dart):
раскрытая белая книга на тёмно-синем фоне, по страницам идёт оранжевая
линия маршрута от точки начала к точке финиша.

Запуск из корня репозитория:  python3 tool/icons/generate_icons.py
Нужен Pillow (pip install pillow).
"""

import json
import os

from PIL import Image, ImageDraw

NAVY = (0x1A, 0x3A, 0x8F)
ORANGE = (0xF5, 0x7C, 0x00)
WHITE = (255, 255, 255)

# Вся геометрия — в долях стороны плитки (как в _BookPainter).
# Каждая фигура — список команд: ("M", точка), ("L", точка),
# ("Q", контрольная, конец), ("C", контрольная1, контрольная2, конец).
LEFT_PAGE = [
    ("M", (0.15, 0.27)),
    ("Q", (0.33, 0.20), (0.48, 0.31)),
    ("L", (0.48, 0.77)),
    ("Q", (0.33, 0.66), (0.15, 0.72)),
]
RIGHT_PAGE = [
    ("M", (0.85, 0.27)),
    ("Q", (0.67, 0.20), (0.52, 0.31)),
    ("L", (0.52, 0.77)),
    ("Q", (0.67, 0.66), (0.85, 0.72)),
]
ROUTE = [
    ("M", (0.26, 0.58)),
    ("C", (0.36, 0.38), (0.62, 0.70), (0.74, 0.42)),
]
ROUTE_STROKE = 0.055
START = ((0.26, 0.58), 0.045)  # точка начала: центр и радиус
FINISH = ((0.74, 0.42), 0.065)  # точка финиша чуть крупнее
FINISH_INNER = 0.026  # белая середина точки финиша
OUTLINE_STROKE = 0.04  # толщина контура страниц в одноцветных значках

SS = 4  # сглаживание: рисуем в 4 раза крупнее и уменьшаем


def _bezier(points, t):
    """Точка кривой Безье любой степени (алгоритм де Кастельжо)."""
    pts = list(points)
    while len(pts) > 1:
        pts = [
            (a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t)
            for a, b in zip(pts, pts[1:])
        ]
    return pts[0]


def flatten(cmds, steps=48):
    """Превращает команды пути в ломаную (для рисования в Pillow)."""
    out = []
    cur = None
    for op, *pts in cmds:
        if op in ("M", "L"):
            cur = pts[0]
            out.append(cur)
        else:
            ctrl = [cur, *pts]
            out += [_bezier(ctrl, i / steps) for i in range(1, steps + 1)]
            cur = pts[-1]
    return out


def draw_logo(draw, x0, y0, side, page=WHITE, route=ORANGE):
    """Рисует книгу и маршрут в квадрате (x0, y0, side)."""

    def tr(p):
        return (x0 + p[0] * side, y0 + p[1] * side)

    for shape in (LEFT_PAGE, RIGHT_PAGE):
        draw.polygon([tr(p) for p in flatten(shape)], fill=page)
    line = [tr(p) for p in flatten(ROUTE)]
    width = round(ROUTE_STROKE * side)
    draw.line(line, fill=route, width=width, joint="curve")
    for (c, r), fill in ((START, route), (FINISH, route)):
        x, y = tr(c)
        rr = r * side
        draw.ellipse((x - rr, y - rr, x + rr, y + rr), fill=fill)
    x, y = tr(FINISH[0])
    ri = FINISH_INNER * side
    draw.ellipse((x - ri, y - ri, x + ri, y + ri), fill=page)


def tile(size, margin=0.0, radius=0.28, square=False):
    """Плитка логотипа: скруглённый квадрат (или полный квадрат) с отступом."""
    big = size * SS
    img = Image.new("RGBA", (big, big), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    m = margin * big
    side = big - 2 * m
    if square:
        d.rectangle((0, 0, big, big), fill=NAVY)
    else:
        d.rounded_rectangle((m, m, m + side, m + side), radius * side, fill=NAVY)
    draw_logo(d, m, m, side)
    return img.resize((size, size), Image.LANCZOS)


def maskable(size, safe=0.72):
    """Иконка на весь квадрат, логотип в безопасной зоне (маска круга/капли)."""
    big = size * SS
    img = Image.new("RGBA", (big, big), NAVY + (255,))
    d = ImageDraw.Draw(img)
    side = big * safe
    off = (big - side) / 2
    draw_logo(d, off, off, side)
    return img.resize((size, size), Image.LANCZOS)


def save(img, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    img.save(path)
    print("  ", path)


def android():
    res = "android/app/src/main/res"
    # Обычные иконки (Android 7.x и ниже): скруглённая плитка с полями.
    for folder, px in {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}.items():
        save(tile(px, margin=0.06, radius=0.22), f"{res}/mipmap-{folder}/ic_launcher.png")
    # Адаптивная иконка (Android 8+) задаётся векторами — см. XML ниже.
    os.makedirs(f"{res}/mipmap-anydpi-v26", exist_ok=True)
    with open(f"{res}/mipmap-anydpi-v26/ic_launcher.xml", "w", encoding="utf-8") as f:
        f.write(
            '<?xml version="1.0" encoding="utf-8"?>\n'
            '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
            '    <background android:drawable="@color/ic_launcher_background" />\n'
            '    <foreground android:drawable="@drawable/ic_launcher_foreground" />\n'
            '    <monochrome android:drawable="@drawable/ic_launcher_monochrome" />\n'
            "</adaptive-icon>\n"
        )
    # Логотип на холсте 108×108 dp, плитка — центральные 72 dp (безопасная зона).
    write_vector(f"{res}/drawable/ic_launcher_foreground.xml", 108, 18, 72, outline=False)
    # Одноцветные значки: контур страниц и маршрут одним белым цветом.
    write_vector(f"{res}/drawable/ic_launcher_monochrome.xml", 108, 18, 72, outline=True)
    # Значок уведомления: только белый силуэт на прозрачном фоне (требование Android).
    write_vector(f"{res}/drawable/ic_stat_marshrut.xml", 24, -1.0, 28, outline=True)
    print("  ", f"{res}/drawable/*.xml")


def write_vector(path, viewport, offset, side, outline):
    """Векторный drawable с логотипом: плитка размером side со сдвигом offset.

    offset < 0 — логотип по центру холста. outline=True — одноцветный
    вариант (контур страниц вместо заливки, всё белое).
    """
    if offset < 0:
        ox = oy = viewport / 2 - 0.5 * side
    else:
        ox = oy = offset

    def p(pt):
        return f"{ox + pt[0] * side:.2f},{oy + pt[1] * side:.2f}"

    def data(cmds, close):
        parts = [op + " ".join(p(pt) for pt in pts) for op, *pts in cmds]
        return " ".join(parts) + (" Z" if close else "")

    def circle(c, r):
        x, y = ox + c[0] * side, oy + c[1] * side
        r *= side
        return (
            f"M{x - r:.2f},{y:.2f} a{r:.2f},{r:.2f} 0 1,0 {2 * r:.2f},0 "
            f"a{r:.2f},{r:.2f} 0 1,0 {-2 * r:.2f},0"
        )

    pages = data(LEFT_PAGE, True) + " " + data(RIGHT_PAGE, True)
    route_color = "#FFFFFF" if outline else "#F57C00"
    if outline:
        page_attrs = (
            '        android:strokeColor="#FFFFFF"\n'
            f'        android:strokeWidth="{OUTLINE_STROKE * side:.2f}"\n'
            '        android:strokeLineJoin="round" />\n'
        )
    else:
        page_attrs = '        android:fillColor="#FFFFFF" />\n'
    dots = circle(*START) + " " + circle(*FINISH)
    with open(path, "w", encoding="utf-8") as f:
        f.write(
            '<?xml version="1.0" encoding="utf-8"?>\n'
            '<vector xmlns:android="http://schemas.android.com/apk/res/android"\n'
            f'    android:width="{viewport}dp"\n'
            f'    android:height="{viewport}dp"\n'
            f'    android:viewportWidth="{viewport}"\n'
            f'    android:viewportHeight="{viewport}">\n'
            "    <path\n"
            f'        android:pathData="{pages}"\n'
            + page_attrs
            + "    <path\n"
            f'        android:pathData="{data(ROUTE, False)}"\n'
            f'        android:strokeColor="{route_color}"\n'
            f'        android:strokeWidth="{ROUTE_STROKE * side:.2f}"\n'
            '        android:strokeLineCap="round" />\n'
            "    <path\n"
            f'        android:pathData="{dots}"\n'
            f'        android:fillColor="{route_color}" />\n'
            + (
                ""
                if outline
                else "    <path\n"
                f'        android:pathData="{circle(FINISH[0], FINISH_INNER)}"\n'
                '        android:fillColor="#FFFFFF" />\n'
            )
            + "</vector>\n"
        )


def web():
    save(tile(192, margin=0.04), "web/icons/Icon-192.png")
    save(tile(512, margin=0.04), "web/icons/Icon-512.png")
    save(maskable(192), "web/icons/Icon-maskable-192.png")
    save(maskable(512), "web/icons/Icon-maskable-512.png")
    save(tile(32, margin=0.0, radius=0.22), "web/favicon.png")


def windows():
    sizes = [16, 24, 32, 48, 64, 128, 256]
    path = "windows/runner/resources/app_icon.ico"
    tile(256, margin=0.02, radius=0.22).save(path, sizes=[(s, s) for s in sizes])
    print("  ", path)


def ios():
    folder = "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    with open(f"{folder}/Contents.json", encoding="utf-8") as f:
        images = json.load(f)["images"]
    for item in images:
        base = float(item["size"].split("x")[0])
        px = round(base * int(item["scale"].rstrip("x")))
        # iOS сам скругляет углы и не допускает прозрачность.
        img = tile(px, square=True).convert("RGB")
        img.save(f"{folder}/{item['filename']}")
    print("  ", f"{folder}/*.png")


def master():
    save(tile(1024, margin=0.0, radius=0.22), "tool/icons/app_icon_1024.png")


if __name__ == "__main__":
    master()
    android()
    web()
    windows()
    ios()
