#!/usr/bin/env python3
"""Renders RyVPN's icons from the app's symbol.

The mark is a white lightning bolt on a cyan-to-blue gradient tile. From
it: Android's adaptive icon (background, foreground, and monochrome
layers), the legacy launcher PNGs, the Windows multi-size .ico, the
Windows runner's icon, and the app's logo PNG.
"""
import os
import struct
import subprocess
import zlib

import cairosvg
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
APP = os.path.join(ROOT, "app")
TMP = "/tmp/ryvpn-icons"
os.makedirs(TMP, exist_ok=True)

# The app's mark, authored as SVG (assets/logo.svg): the tile and the bolt.
# The adaptive icon's layers are derived from the same paths.
LOGO_SVG = os.path.join(APP, "assets/logo.svg")

# The bolt's outline, as measured from the source picture (the tile is a
# 100x100 box; the bolt spans about 42% of its width), the same path as
# assets/logo.svg draws.
BOLT = ("M52 15.6 L64.9 15.7 L65.8 16.5 L65.8 18.5 L56.4 37.9 "
        "L71.7 38.3 L72.7 39.2 L72.7 40.4 L39 80.1 L36.7 82 "
        "L35.3 81.4 L35.3 79.9 L45.3 52.6 L32.4 52.5 L31.2 51.1 "
        "L31.6 49.1 L49.8 16.7 Z")

# The adaptive icon's foreground: the bolt alone, centred on the 108 dp
# canvas inside the 66 dp safe zone, on a transparent background.
FG_SVG = f"""<svg xmlns="http://www.w3.org/2000/svg" width="432" height="432" viewBox="0 0 108 108">
  <g transform="translate(7.06 9.9) scale(0.9036)">
    <path d="{BOLT}"
          fill="#FFFFFF" stroke="#FFFFFF" stroke-width="1.2"
          stroke-linejoin="round" stroke-linecap="round"/>
  </g>
</svg>"""

# The adaptive icon's background: the tile's gradient, full-bleed.
BG_SVG = """<svg xmlns="http://www.w3.org/2000/svg" width="432" height="432" viewBox="0 0 108 108">
  <defs>
    <linearGradient id="g" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="#44EDD2"/>
      <stop offset="0.25" stop-color="#18DCD0"/>
      <stop offset="0.5" stop-color="#03C3C8"/>
      <stop offset="0.75" stop-color="#02AABF"/>
      <stop offset="1" stop-color="#0290B6"/>
    </linearGradient>
  </defs>
  <rect width="108" height="108" fill="url(#g)"/>
</svg>"""


def render(svg, path, size, rx=None):
    """Renders an SVG text (or, when it names a file, that file) to a PNG."""
    if os.path.exists(svg):
        with open(svg, encoding="utf-8") as f:
            text = f.read()
    else:
        text = svg
    text = text.replace("{size}", str(size)).replace("{rx}", str(rx if rx is not None else 20))
    cairosvg.svg2png(bytestring=text.encode(), write_to=path,
                     output_width=size, output_height=size)
    return path


def main():
    res = os.path.join(APP, "android/app/src/main/res")
    mipmap = {
        "mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192,
    }
    for name, size in mipmap.items():
        folder = os.path.join(res, f"mipmap-{name}")
        os.makedirs(folder, exist_ok=True)
        render(LOGO_SVG, os.path.join(folder, "ic_launcher.png"), size)
        # The layers, 108 dp each.
        layer = int(size * 108 / 48)
        render(BG_SVG, os.path.join(folder, "ic_launcher_background.png"), layer)
        render(FG_SVG, os.path.join(folder, "ic_launcher_foreground.png"), layer)
        render(FG_SVG, os.path.join(folder, "ic_launcher_monochrome.png"), layer)

    # The Windows icon: every size Explorer and the taskbar use.
    sizes = [16, 24, 32, 48, 64, 128, 256]
    images = []
    for size in sizes:
        path = os.path.join(TMP, f"icon-{size}.png")
        render(LOGO_SVG, path, size)
        images.append((size, path))
    ico = os.path.join(APP, "windows/runner/resources/app_icon.ico")
    os.makedirs(os.path.dirname(ico), exist_ok=True)
    with open(ico, "wb") as f:
        f.write(_ico(images))
    print("wrote", ico)

    # The core's executable icon (Windows resources).
    core_ico = os.path.join(ROOT, "core/internal/desktop/appicon.ico")
    with open(core_ico, "wb") as f:
        f.write(_ico(images))
    print("wrote", core_ico)



def _ico(images):
    """An ICO file with PNG-compressed entries (Windows Vista and later)."""
    entries = []
    data = b""
    offset = 6 + 16 * len(images)
    for size, path in images:
        with open(path, "rb") as f:
            png = f.read()
        entries.append(
            struct.pack(
                "<BBBBHHII",
                size if size < 256 else 0,
                size if size < 256 else 0,
                0, 0, 1, 32, len(png), offset,
            )
        )
        data += png
        offset += len(png)
    header = struct.pack("<HHH", 0, 1, len(images))
    return header + b"".join(entries) + data


if __name__ == "__main__":
    main()
