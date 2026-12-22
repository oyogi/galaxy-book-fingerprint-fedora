# Contributing

The most useful thing you can do is
[tell how it went on your laptop](https://github.com/oyogi/galaxy-book-fingerprint-fedora/issues/new?template=laptop.yml).
Bug reports and pull requests are welcome too. For a larger change, open an issue first.

Changes to the driver itself belong in
[its own project](https://github.com/kpagnussat/canvasbio-cb2000).

## Build

You need Podman (`sudo dnf install podman`) and about 5 minutes.

```sh
git clone https://github.com/oyogi/galaxy-book-fingerprint-fedora.git
cd galaxy-book-fingerprint-fedora
./build.sh
./install.sh dist/libfprint-cb2000.fc45.x86_64.rpm
```

`build.sh` takes Fedora's signed source of libfprint, adds the patches, builds everything
in a container and runs the tests of libfprint.

## Files

| File | What it does |
| --- | --- |
| `install.sh` | installs the package and turns on fingerprint login |
| `build.sh` | builds the package |
| `patches/0001-*.patch` | the driver, as offered to libfprint in merge request 687 |
| `patches/0002-*.patch` | stops the reading when the laptop sleeps and starts it again after |
| `patches/0003-*.patch` | frees the reader when a program lets go of it during sleep |
| `tests/install.sh` | installs, updates and removes the package in containers |

## Change a patch

The patches go, in order, on top of the libfprint version that Fedora ships:

```sh
git clone --branch v1.94.100 https://gitlab.freedesktop.org/libfprint/libfprint.git
cd libfprint
git am ../patches/*.patch
```

Change the code, amend its commit and export it again with `git format-patch`.

## Before a pull request

- Run `shellcheck *.sh tests/*.sh`, `./build.sh` and `tests/install.sh`.
- If you have the reader, add a finger, unlock the screen with it and do it again after
  the laptop sleeps.
- Keep `README.md` and `README.pt-BR.md` the same.
- Use [Conventional Commits](https://www.conventionalcommits.org), such as `fix(install): …`.

## Release

Add the version to `CHANGELOG.md`, commit it as `chore(release): 1.0.0` and push the tag
`v1.0.0`. GitHub builds, tests and publishes the package.
