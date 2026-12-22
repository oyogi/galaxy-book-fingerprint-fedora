# AGENTS.md

Packages a fingerprint driver for Fedora: patches on top of Fedora's own libfprint, a
build script and an installer. The files, the build and the way to change a patch are in
[CONTRIBUTING.md](CONTRIBUTING.md).

## Commands

| Command | What it checks |
| --- | --- |
| `shellcheck *.sh tests/*.sh` | the scripts |
| `./build.sh` | builds the package in a container and runs the tests of libfprint, about 5 minutes |
| `tests/install.sh` | installs, updates and removes the package in containers, after `./build.sh` |

## Rules

- Never run `install.sh` on the computer in use: it replaces a system library and changes
  how people log in. `tests/install.sh` does it in containers.
- `build.sh` checks the signature of Fedora's source. Keep that check.
- `install.sh` runs through `curl … | bash`, so everything stays inside functions and a
  download cut short runs nothing.
- Every message of the installer has an English and a Portuguese text, through `say` or
  `fail`.
- Export patches with `git format-patch`, never edit them by hand. Changes to the driver
  itself belong in [its own project](https://github.com/kpagnussat/canvasbio-cb2000).
- Keep the authors and licenses in `COPYRIGHT`.
- `README.md` and `README.pt-BR.md` say the same.
- Comments are few and in lowercase. They give reasons, they do not retell the code.
- Say so when a change was not tried on a laptop with the reader.
- Commits follow [Conventional Commits](https://www.conventionalcommits.org). A `v*` tag
  publishes a release, so leave tags to the author.
