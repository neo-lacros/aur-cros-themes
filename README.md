# cros-themes

Authentic ChromeOS M160 Jelly Material You themes for Linux desktops, reverse-ported from ChromeOS `cros_ref_colors.json5` and `cros_sys_colors.json5` token semantics.

## Outputs

- **GTK2/3/4**: `CrosJelly-Light`, `CrosJelly-Dark` under `share/themes/`
- **Qt5/Qt6 (qt5ct/qt6ct)**: color palettes and QSS under `share/qt5ct/`, `share/qt6ct/`
- **Kvantum**: `CrosJelly-Light`, `CrosJelly-Dark` under `share/Kvantum/`
- **KDE color schemes**: `CrosJellyLight.colors`, `CrosJellyDark.colors` under `share/color-schemes/`
- **CLI**: `cros-theme-apply`

## Build / Generate

```bash
python3 gen_cros_themes.py --out out
# or
make generate OUT=out
```

Optional real token parsing (falls back to embedded verified M160 Jelly tokens when unavailable):

```bash
python3 gen_cros_themes.py \
  --out out \
  --chromium-src /path/to/chromium/src \
  --cros-src /path/to/chromiumos
```

Environment variables: `CHROMIUM_LOCAL_SRC` or `CHROMIUM_SRC`, `CROS_LOCAL_SRC` or `CROS_SRC`.

Validate generated output:

```bash
python3 gen_cros_themes.py --validate out
```

## Install

```bash
make install PREFIX=/usr DESTDIR=/
```

## cros-theme-apply

```bash
cros-theme-apply --mode light|dark --toolkit all|gtk|qt|icons [--dry-run]
cros-theme-apply --self-test [--root /usr]
```

- `--mode`: `light` or `dark` (default: `light`)
- `--toolkit`: `all`, `gtk`, `qt`, or `icons` (default: `all`)
- `--dry-run`: print actions without modifying files
- `--self-test`: validates GTK2 gtkrc syntax, GTK3/GTK4 `@define-color` & brace balance, Qt5ct/Qt6ct 21-role palettes, QSS brace balance, Kvantum SVG XML + kvconfig INI parse, KDE `.colors` INI parse, and CrosAdapta installation.

## Dependencies

- Python 3 (stdlib only) for generation and `cros-theme-apply`
- Optional runtime: `gtk3`, `gtk4`, `qt5ct`, `qt6ct`, `kvantum`, `gsettings`

## License

BSD-3-Clause. See `LICENSE`.
