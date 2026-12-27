<div align="center">

# Galaxy Book fingerprint on Fedora

**Unlock your Samsung Galaxy Book with your finger.**

![Fedora 45](https://img.shields.io/badge/Fedora-45-51a2da?logo=fedora&logoColor=white)
[![Release](https://img.shields.io/github/v/release/oyogi/galaxy-book-fingerprint-fedora?color=1a5fb4)](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest)
[![CI](https://github.com/oyogi/galaxy-book-fingerprint-fedora/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/oyogi/galaxy-book-fingerprint-fedora/actions/workflows/ci.yml)
[![License LGPL-2.1-or-later](https://img.shields.io/badge/license-LGPL--2.1--or--later-1a5fb4)](LICENSE)

[Check the reader](#check-your-laptop) · [Install](#install) · [Remove](#remove) · [Português](README.pt-BR.md)

</div>

This package adds the driver for the CanvasBio CB2000 reader (`2df0:0003`) in
the power button of the Galaxy Book2 360 and Book3 360. The [current release](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest)
targets **Fedora 45 x86_64** with `dnf`, including Workstation and KDE.
The installer does not support Atomic desktops.

## Check your laptop

Open the **Terminal** app, paste this and press Enter:

```sh
lsusb -d 2df0:0003
```

If a line shows up, you have this reader. If nothing shows up, your laptop has a
different one and this will not help.

## Install

The [release installer](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest/download/install.sh) replaces Fedora’s `libfprint` library and locks its
version. Review [how to verify the RPM](SECURITY.md) and [how to restore
Fedora’s package](#remove) before you run it.

1. In the Terminal, paste this and type your password when it asks:

   ```sh
   curl -fsSL https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest/download/install.sh | bash
   ```

   If the installer warns about `fprintd` or Settings cannot find the reader,
   restart the laptop and try again.

2. Open **Settings → System → Users → Fingerprint Authentication** and add your finger.
   Rest it on the power button **without pressing**, lift it, and repeat until it is done.

On KDE Plasma, the second step is in **System Settings → Users**.

## Use

Lock the screen, press any key and touch the reader.

On GNOME, you can skip the key and unlock with the screen off by adding
[Screen-Off Fingerprint](https://github.com/oyogi/screen-off-fingerprint), a separate and
optional program. With it, you can use your finger even if the lock screen shows no
fingerprint icon.

Your finger also works when an app or `sudo` asks for your password, and the password
still works too:

- On [GNOME 51](https://github.com/GNOME/gdm/blob/51.0/NEWS#L9-L12), the login screen
  does not offer a fingerprint when you turn the laptop on. Log in with your password
  to start using your finger to unlock the screen.
- In `sudo`, press <kbd>Ctrl</kbd>+<kbd>C</kbd> to type it.
- In other windows, the password field shows up after 3 wrong touches or 30 seconds.

## Update

Run the install command again. Do it after upgrading Fedora too.

The installer locks this package, because a Fedora update would remove the driver. The
lock also holds back Fedora's own fixes for it, so look for
[new versions](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases) now and then.

## Remove

```sh
sudo dnf versionlock delete libfprint && sudo dnf distro-sync -y libfprint
```

## Good to know

- It is made for convenience. The reader sees a small part of your finger and cannot tell
  a fake one.
- Once in a while, the reader takes a second or two to be ready again.
- It was tested on a Galaxy Book3 360 (NP730QFG). Sleep, updates and USB errors were tested
  in virtual machines with a simulated reader. Do you have another model?
  [Tell me how it went](https://github.com/oyogi/galaxy-book-fingerprint-fedora/issues/new?template=laptop.yml).

## How it works

Fedora talks to fingerprint readers through a library called
[libfprint](https://fprint.freedesktop.org). The package is Fedora's own libfprint with
three [patches](patches): the driver, and two fixes that keep the reader working after the
laptop sleeps. GitHub builds it in the open, from the files you see here.

## Credits

[Kristofer Pagnussat](https://github.com/kpagnussat/canvasbio-cb2000) wrote the driver and
[offered it to libfprint](https://gitlab.freedesktop.org/libfprint/libfprint/-/merge_requests/687).
Once it is accepted there, Fedora will support the reader by itself and you will not need
this project anymore.

[Contributing](CONTRIBUTING.md) · [Changelog](CHANGELOG.md) · [LGPL-2.1-or-later](COPYRIGHT)

Not affiliated with Samsung, CanvasBio or the Fedora Project.
