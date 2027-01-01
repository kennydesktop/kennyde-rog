PREFIX  ?= /usr
BINDIR  ?= $(PREFIX)/bin
DATADIR ?= $(PREFIX)/share/kennyde-rog
SYSCONFDIR ?= /etc
DESTDIR ?=

all:

install:
	install -Dm644 VERSION $(DESTDIR)$(PREFIX)/share/kennyde/versions/kennyde-rog
	install -Dm755 bin/kenny-gpu-tray $(DESTDIR)$(BINDIR)/kenny-gpu-tray
	install -Dm755 bin/kennyde-rog-firstrun $(DESTDIR)$(BINDIR)/kennyde-rog-firstrun
	install -Dm644 autostart/kennyde-rog-keybinds.desktop $(DESTDIR)$(SYSCONFDIR)/xdg/autostart/kennyde-rog-keybinds.desktop
	install -Dm644 openbox/kennyde-rog-keybinds.xml $(DESTDIR)$(DATADIR)/kennyde-rog-keybinds.xml
	install -Dm644 autostart/kennyde-rog-gpu-tray.desktop $(DESTDIR)$(SYSCONFDIR)/xdg/autostart/kennyde-rog-gpu-tray.desktop
	sed -i 's|@BINDIR@|$(BINDIR)|g' $(DESTDIR)$(SYSCONFDIR)/xdg/autostart/kennyde-rog-*.desktop

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/share/kennyde/versions/kennyde-rog
	rm -f $(DESTDIR)$(BINDIR)/kenny-gpu-tray $(DESTDIR)$(BINDIR)/kennyde-rog-firstrun
	rm -f $(DESTDIR)$(SYSCONFDIR)/xdg/autostart/kennyde-rog-*.desktop
	rm -rf $(DESTDIR)$(DATADIR)

.PHONY: all install uninstall
