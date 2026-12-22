#!/bin/bash
# usage: tests/install.sh [fedora version], after ./build.sh
set -euo pipefail

cd "$(dirname "$0")/.."

if [[ ! -e /run/.containerenv && ! -e /.dockerenv ]]; then
    engine=$(command -v podman || command -v docker)
    usb=$(mktemp -d)
    trap 'rm -rf "$usb"' EXIT
    mkdir -p "$usb/none" "$usb/reader/3-5"
    echo 2df0 >"$usb/reader/3-5/idVendor"
    echo 0003 >"$usb/reader/3-5/idProduct"
    chmod -R a+rX "$usb"

    for scenario in none reader; do
        "$engine" run --rm --security-opt label=disable -v "$PWD:/repo:ro" \
            -v "$usb/$scenario:/sys/bus/usb/devices:ro" \
            "registry.fedoraproject.org/fedora:${1:-45}" /repo/tests/install.sh "$scenario"
    done
    exit
fi

package=$(ls dist/*.rpm)

expect() {
    if ! "${@:2}"; then
        echo "FAIL: $1" >&2
        exit 1
    fi
    echo "ok: $1"
}
not() { ! "$@"; }
patched() { rpm -q libfprint | grep -q cb2000; }
enabled() { authselect current | grep -q with-fingerprint; }

if [[ $1 == none ]]; then
    expect "refuses a computer without the reader" not ./install.sh "$package"
    expect "and installs nothing" not rpm -q libfprint
    exit
fi

dnf -y -q install authselect fprintd fprintd-pam sudo
authselect select local --force >/dev/null

./install.sh "$package"
expect "installs the driver over the package from fedora" patched
expect "turns on the fingerprint login" enabled

dnf -y -q distro-sync libfprint
expect "a fedora update keeps the driver" patched

./install.sh "$package"
expect "running it again works" patched

# keep in step with the readme
sudo dnf versionlock delete libfprint && sudo dnf distro-sync -y libfprint
expect "removing it brings the package from fedora back" not patched
