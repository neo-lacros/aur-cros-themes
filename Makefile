PREFIX ?= /usr
DESTDIR ?=
OUT ?= out

.PHONY: all generate install check test clean

all: generate

generate:
	python3 gen_cros_themes.py --out $(OUT)

install: generate
	install -d $(DESTDIR)$(PREFIX)/share/themes
	cp -a $(OUT)/share/themes/. $(DESTDIR)$(PREFIX)/share/themes/
	install -d $(DESTDIR)$(PREFIX)/share/qt5ct/colors $(DESTDIR)$(PREFIX)/share/qt5ct/qss
	install -d $(DESTDIR)$(PREFIX)/share/qt6ct/colors $(DESTDIR)$(PREFIX)/share/qt6ct/qss
	install -d $(DESTDIR)$(PREFIX)/share/Kvantum
	install -d $(DESTDIR)$(PREFIX)/share/color-schemes
	install -d $(DESTDIR)$(PREFIX)/bin
	cp -a $(OUT)/share/qt5ct/colors/. $(DESTDIR)$(PREFIX)/share/qt5ct/colors/
	cp -a $(OUT)/share/qt5ct/qss/. $(DESTDIR)$(PREFIX)/share/qt5ct/qss/
	cp -a $(OUT)/share/qt6ct/colors/. $(DESTDIR)$(PREFIX)/share/qt6ct/colors/
	cp -a $(OUT)/share/qt6ct/qss/. $(DESTDIR)$(PREFIX)/share/qt6ct/qss/
	cp -a $(OUT)/share/Kvantum/. $(DESTDIR)$(PREFIX)/share/Kvantum/
	cp -a $(OUT)/share/color-schemes/. $(DESTDIR)$(PREFIX)/share/color-schemes/
	install -Dm755 cros-theme-apply $(DESTDIR)$(PREFIX)/bin/cros-theme-apply

check: generate
	python3 ./cros-theme-apply --self-test --root $(OUT)

test: check

clean:
	rm -rf $(OUT)
