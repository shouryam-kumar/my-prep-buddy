# Draws the Medha kolam mark and writes every launcher, splash and store asset.
#
# The mark is a five-loop sikku kolam: one unbroken line (an epitrochoid) woven
# around five gold pulli (dots), with the warm flame dot at the centre.
#
#   python3 design/icons/make_icons.py          # from exam_prep_os/
#   dart run flutter_native_splash:create       # then rebuild the splash drawables
import math, os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
HERE = os.path.dirname(os.path.abspath(__file__))
FIGTREE = os.path.join(ROOT, 'assets', 'google_fonts', 'Figtree-Bold.ttf')
SS = 4                                   # supersampling factor

INDIGO = (91, 78, 230)
INDIGO_DEEP = (52, 41, 160)
NIGHT = (18, 17, 32)
FLAME = (255, 122, 46)
GOLD = (245, 192, 74)
WHITE = (255, 255, 255)

LOOPS = 5
ROT = -math.pi / 2                       # one loop points straight up
# Proportions of the mark, as fractions of its outer radius.
LINE_W = 44 / 320
DOT_R = 28 / 320
CENTRE_R = 40 / 320
DOT_AT = 0.5                             # loop dots sit halfway out


def lerp(a, b, t):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(len(a)))


def gradient(size):
    """The indigo background, lighter top-left to deeper bottom-right."""
    g = Image.new('RGB', (64, 64))
    px = g.load()
    for y in range(64):
        for x in range(64):
            px[x, y] = lerp(INDIGO, INDIGO_DEEP, (x + y) / 128)
    return g.resize((size, size), Image.BILINEAR).convert('RGBA')


def kolam_path(cx, cy, R, n=3000):
    k = LOOPS + 1
    raw = [(math.cos(t) - 0.6 * math.cos(k * t), math.sin(t) - 0.6 * math.sin(k * t))
           for t in (2 * math.pi * i / n for i in range(n + 1))]
    m = max(math.hypot(x, y) for x, y in raw)
    cr, sr = math.cos(ROT), math.sin(ROT)
    return [(cx + R * (x * cr - y * sr) / m, cy + R * (x * sr + y * cr) / m) for x, y in raw]


def disc(d, c, r, fill):
    d.ellipse([c[0] - r, c[1] - r, c[0] + r, c[1] + r], fill=fill)


def draw_mark(img, cx, cy, R, line=WHITE, dots=GOLD, centre=FLAME, progress=1.0, pop=1.0):
    """Draws the kolam centred at (cx, cy) with outer radius R (pixels, before stroke).

    `progress` (0..1) traces the line; `pop` (0..1) grows the dots. Both are
    used by the draw-on animation preview; the static mark uses 1.0 for each.
    """
    d = ImageDraw.Draw(img)
    pts = kolam_path(cx, cy, R)
    for q in pts[:max(1, int(len(pts) * progress))]:
        disc(d, q, R * LINE_W / 2, line)
    for j in range(LOOPS):
        t = min(1.0, max(0.0, pop * (LOOPS + 1) - j))      # one after another
        if t <= 0:
            continue
        a = ROT + 2 * math.pi * j / LOOPS
        disc(d, (cx + DOT_AT * R * math.cos(a), cy + DOT_AT * R * math.sin(a)), R * DOT_R * t, dots)
    t = min(1.0, max(0.0, pop * (LOOPS + 1) - LOOPS))
    if t > 0:
        disc(d, (cx, cy), R * CENTRE_R * t, centre)


def rounded_mask(size, radius_frac):
    m = Image.new('L', (size * SS, size * SS), 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, size * SS - 1, size * SS - 1],
                                        radius=size * SS * radius_frac, fill=255)
    return m.resize((size, size), Image.LANCZOS)


def full_icon(size, R_frac=320 / 1024, **kw):
    """The square icon with background (iOS, store, legacy Android)."""
    N = size * SS
    img = gradient(N)
    draw_mark(img, N / 2, N / 2, N * R_frac, **kw)
    return img.resize((size, size), Image.LANCZOS)


def mark_only(size, R_frac, **kw):
    """The mark on a transparent canvas (adaptive foreground, splash)."""
    N = size * SS
    img = Image.new('RGBA', (N, N), (0, 0, 0, 0))
    draw_mark(img, N / 2, N / 2, N * R_frac, **kw)
    return img.resize((size, size), Image.LANCZOS)


# Adaptive icons are 108dp; launchers mask them to a shape inside the central
# 66dp circle. Keep the whole mark (radius + half the stroke) within ~60dp.
ADAPTIVE_R = (30 / (1 + LINE_W / 2)) / 108


def android():
    res = os.path.join(ROOT, 'android', 'app', 'src', 'main', 'res')
    for dpi, scale in (('mdpi', 1), ('hdpi', 1.5), ('xhdpi', 2), ('xxhdpi', 3), ('xxxhdpi', 4)):
        folder = os.path.join(res, 'mipmap-' + dpi)
        fg = int(108 * scale)
        mark_only(fg, ADAPTIVE_R).save(os.path.join(folder, 'ic_launcher_foreground.png'))
        # Android 13 themed icons: the launcher tints this single-colour shape.
        mark_only(fg, ADAPTIVE_R, dots=WHITE, centre=WHITE).save(
            os.path.join(folder, 'ic_launcher_monochrome.png'))
        legacy = int(48 * scale)
        icon = full_icon(legacy)
        icon.putalpha(rounded_mask(legacy, 0.18))
        icon.save(os.path.join(folder, 'ic_launcher.png'))


def ios():
    folder = os.path.join(ROOT, 'ios', 'Runner', 'Assets.xcassets', 'AppIcon.appiconset')
    master = full_icon(1024).convert('RGB')       # App Store icons must have no alpha
    for name in os.listdir(folder):
        if not name.endswith('.png'):
            continue
        size = Image.open(os.path.join(folder, name)).size[0]
        master.resize((size, size), Image.LANCZOS).save(os.path.join(folder, name))


def splash():
    images = os.path.join(ROOT, 'assets', 'images')
    # Pre-12 splash: the icon itself, centred on the night background.
    icon = full_icon(512)
    icon.putalpha(rounded_mask(512, 0.23))
    icon.save(os.path.join(images, 'splash_logo.png'))
    # Android 12+: the system draws the indigo circle (icon_background_color);
    # the image is 1152px with the visible circle 768px across.
    mark_only(1152, 0.21).save(os.path.join(images, 'splash_logo_android12.png'))


def web():
    """Favicon and the installable web app icons."""
    folder = os.path.join(ROOT, 'web')
    for size, path in ((64, 'favicon.png'), (192, 'icons/Icon-192.png'), (512, 'icons/Icon-512.png')):
        icon = full_icon(size)
        icon.putalpha(rounded_mask(size, 0.23))
        icon.save(os.path.join(folder, path))
    # Maskable icons are cropped by the browser to any shape inside the
    # central 80% circle, so they fill the square; the mark already sits inside.
    for size in (192, 512):
        full_icon(size).convert('RGB').save(os.path.join(folder, 'icons', 'Icon-maskable-%d.png' % size))


def lockup(name, dark):
    """Mark + 'medha' wordmark for the store listing and website."""
    W, H = 1800, 600
    img = Image.new('RGBA', (W, H), (NIGHT if dark else (250, 250, 252)) + (255,))
    icon = full_icon(360)
    icon.putalpha(rounded_mask(360, 0.23))
    img.alpha_composite(icon, (120, 120))
    d = ImageDraw.Draw(img)
    f = ImageFont.truetype(FIGTREE, 250)
    l, t, r, b = d.textbbox((0, 0), 'medha', font=f)
    x, y = 560, 300 - (t + b) / 2
    d.text((x, y), 'medha', font=f, fill=WHITE if dark else (28, 26, 46))
    disc(d, (x + r + 26, y + b - 30), 30, FLAME)   # the full stop echoes the centre dot
    img.convert('RGB').save(os.path.join(HERE, name))


if __name__ == '__main__':
    full_icon(1024).convert('RGB').save(os.path.join(HERE, 'medha_icon_1024.png'))
    full_icon(512).convert('RGB').save(os.path.join(HERE, 'play_store_512.png'))
    mark_only(1024, 0.42).save(os.path.join(HERE, 'medha_mark_transparent.png'))
    lockup('medha_lockup_light.png', dark=False)
    lockup('medha_lockup_dark.png', dark=True)
    android()
    ios()
    splash()
    web()
    print('done')
