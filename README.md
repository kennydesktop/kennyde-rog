# kennyde-rog

Extras for [KennyDE](https://github.com/kennydesktop/kennyde) on ASUS ROG laptops.

- **`kenny-gpu-tray`**: the discrete GPU's power state (active / sleeping / off) and the
  performance profile in Cairo-Tray, read from sysfs. Click it for ROG Control Center.
  Uses the Kenny Glow ROG icons when the icon theme has them, ROG Control Center's own
  icon otherwise. Starts in KennyDE sessions (`/etc/xdg/autostart/kennyde-rog-gpu-tray.desktop`).
- **ROG keys** for Openbox: the ROG key opens ROG Control Center, Fn+F4 cycles the Aura
  lighting, Fn+F5 the performance profile (`kenny-fnkey`, from KennyDE). Add them to your
  `~/.config/openbox/rc.xml` with:

  ```sh
  kennyde-keybinds /usr/share/kennyde-rog/kennyde-rog-keybinds.xml
  ```

  This happens by itself on each user's first KennyDE login (`kennyde-rog-firstrun`).

Install: `make install`, or `packaging/arch/PKGBUILD` on Arch. Needs `kennyde`;
`asusctl` and `rog-control-center` are optional.

License: GPL-3.0-or-later.
