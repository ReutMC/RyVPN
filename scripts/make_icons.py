#!/usr/bin/env python3
"""Renders RyVPN's icons from the app's symbol.

The mark is a white lightning bolt with round-joined corners on a
turquoise gradient tile. From it: Android's adaptive icon (background,
foreground, and monochrome layers), the legacy launcher PNGs, the Windows
multi-size .ico, the Windows runner's icon, and the app's logo PNG.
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

TILE_SVG = """<svg xmlns="http://www.w3.org/2000/svg" width="{size}" height="{size}" viewBox="0 0 100 100">
  <defs>
    <linearGradient id="g" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#19D3E3"/>
      <stop offset="1" stop-color="#0A8FA3"/>
    </linearGradient>
  </defs>
  <rect width="100" height="100" rx="{rx}" fill="url(#g)"/>
  <path d="M57 8 L19 56 L44 56 L40 92 L81 44 L54 44 Z"
        fill="#FFFFFF" stroke="#FFFFFF" stroke-width="7"
        stroke-linejoin="round" stroke-linecap="round"/>
</svg>"""

# The adaptive icon's foreground: the bolt alone, inside the 66/108 safe
# zone, on a transparent 108 dp canvas.
FG_SVG = """<svg xmlns="http://www.w3.org/2000/svg" width="432" height="432" viewBox="0 0 108 108">
  <path d="M58 27 L33 58 L48 58 L45 81 L73 50 L57 50 Z"
        fill="#FFFFFF" stroke="#FFFFFF" stroke-width="5"
        stroke-linejoin="round" stroke-linecap="round"/>
</svg>"""

BG_SVG = """<svg xmlns="http://www.w3.org/2000/svg" width="432" height="432" viewBox="0 0 108 108">
  <defs>
    <linearGradient id="g" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#19D3E3"/>
      <stop offset="1" stop-color="#0A8FA3"/>
    </linearGradient>
  </defs>
  <rect width="108" height="108" fill="url(#g)"/>
</svg>"""


def render(svg, path, size, rx=None):
    text = svg.replace("{size}", str(size)).replace("{rx}", str(rx if rx is not None else 20))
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
        render(TILE_SVG, os.path.join(folder, "ic_launcher.png"), size, rx=20)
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
        render(TILE_SVG, path, size, rx=18)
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

    # The app's logo, for the UI.
    logo = os.path.join(APP, "assets/logo.png")
    render(TILE_SVG, logo, 512, rx=22)
    print("wrote", logo)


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
