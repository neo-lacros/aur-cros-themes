# Maintainer: Shadichy <shadichy@blisslabs.org>

pkgbase=cros-themes
pkgname=('cros-gtk-theme' 'cros-qt-theme')
pkgver=1.0.0
pkgrel=2
pkgdesc='ChromeOS Jelly themes for GTK and Qt'
arch=('any')
url='https://github.com/neo-lacros/cros-themes'
license=('BSD-3-Clause')
makedepends=('python' 'git')
source=(
  'cros-themes::git+https://github.com/neo-lacros/cros-themes.git#tag=v${pkgver}'
  'cros-adapta::git+https://chromium.googlesource.com/chromiumos/third_party/cros-adapta#branch=master'
)
sha256sums=('SKIP'
            'SKIP')

build() {
  local _ref _sys _pal
  _ref="${CHROMIUM_LOCAL_SRC:-}/ui/chromeos/styles/cros_ref_colors.json5"
  _sys="${CHROMIUM_LOCAL_SRC:-}/ui/chromeos/styles/cros_sys_colors.json5"
  _pal="${CHROMIUM_LOCAL_SRC:-}/ui/chromeos/styles/cros_palette.json5"
  cd "${srcdir}/cros-themes"
  python3 gen_cros_themes.py --out "${srcdir}/build" --ref "${_ref}" --sys "${_sys}" --palette "${_pal}"
}

package_cros-gtk-theme() {
  pkgdesc='ChromeOS Jelly GTK2/3/4 themes and authentic CrosAdapta'
  depends=('gtk3' 'gtk4')
  optdepends=('gtk-engine-murrine: GTK2 theme rendering')
  install -d "${pkgdir}/usr/share/themes/CrosAdapta"
  cp -a "${srcdir}/build/share/themes/CrosJelly-Light" "${pkgdir}/usr/share/themes/"
  cp -a "${srcdir}/build/share/themes/CrosJelly-Dark" "${pkgdir}/usr/share/themes/"
  cp -a "${srcdir}/cros-adapta/gtk-2.0" "${pkgdir}/usr/share/themes/CrosAdapta/"
  cp -a "${srcdir}/cros-adapta/gtk-3.0" "${pkgdir}/usr/share/themes/CrosAdapta/"
  cp -a "${srcdir}/cros-adapta/gtk-3.22" "${pkgdir}/usr/share/themes/CrosAdapta/"
  install -Dm644 "${srcdir}/cros-adapta/index.theme" "${pkgdir}/usr/share/themes/CrosAdapta/index.theme"
  install -Dm644 "${srcdir}/cros-themes/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}

package_cros-qt-theme() {
  pkgdesc='ChromeOS Jelly Qt5/Qt6 themes, Kvantum, KDE color schemes, and cros-theme-apply'
  depends=('python')
  optdepends=('qt5ct: Qt5 theme application' 'qt6ct: Qt6 theme application' 'kvantum: Kvantum theme engine')
  install -d "${pkgdir}/usr/share/qt5ct/colors" "${pkgdir}/usr/share/qt5ct/qss"
  install -d "${pkgdir}/usr/share/qt6ct/colors" "${pkgdir}/usr/share/qt6ct/qss"
  install -d "${pkgdir}/usr/share/Kvantum" "${pkgdir}/usr/share/color-schemes" "${pkgdir}/usr/bin"
  cp -a "${srcdir}/build/share/qt5ct/colors/." "${pkgdir}/usr/share/qt5ct/colors/"
  cp -a "${srcdir}/build/share/qt5ct/qss/." "${pkgdir}/usr/share/qt5ct/qss/"
  cp -a "${srcdir}/build/share/qt6ct/colors/." "${pkgdir}/usr/share/qt6ct/colors/"
  cp -a "${srcdir}/build/share/qt6ct/qss/." "${pkgdir}/usr/share/qt6ct/qss/"
  cp -a "${srcdir}/build/share/Kvantum/." "${pkgdir}/usr/share/Kvantum/"
  cp -a "${srcdir}/build/share/color-schemes/." "${pkgdir}/usr/share/color-schemes/"
  install -Dm755 "${srcdir}/cros-themes/cros-theme-apply" "${pkgdir}/usr/bin/cros-theme-apply"
  install -Dm644 "${srcdir}/cros-themes/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
