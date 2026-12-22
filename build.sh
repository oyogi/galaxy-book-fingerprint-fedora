#!/bin/bash
# usage: ./build.sh [fedora version]
set -euo pipefail

cd "$(dirname "$0")"

if [[ ! -e /run/.containerenv && ! -e /.dockerenv ]]; then
    engine=$(command -v podman || command -v docker) || {
        echo "Install podman first: sudo dnf install podman" >&2
        exit 1
    }
    exec "$engine" run --rm --pull=always --security-opt label=disable \
        -v "$PWD:/repo" -w /repo "registry.fedoraproject.org/fedora:${1:-45}" ./build.sh
fi

fedora=$(rpm -E %fedora)
top=$(rpm -E %_topdir)
spec=$top/SPECS/libfprint.spec

dnf -y -q install --setopt=install_weak_deps=False dnf5-plugins rpm-build
dnf -y -q builddep libfprint
dnf -q download --source --destdir /tmp libfprint
rpmkeys --checksig /tmp/libfprint-*.src.rpm | grep 'signatures OK'
rpm -i /tmp/libfprint-*.src.rpm

cp COPYRIGHT patches/*.patch "$top/SOURCES/"
number=900
extra="Source$number: COPYRIGHT"
for patch in patches/*.patch; do
    extra+="\nPatch$((++number)): ${patch##*/}"
done

# fedora skips the tests of libfprint, and some of them fail when run in parallel
sed -i "$spec" \
    -e "/^Source0:/a $extra" \
    -e '/^%autosetup/a cp %{SOURCE900} COPYRIGHT.cb2000' \
    -e 's/^%license COPYING$/& COPYRIGHT.cb2000/' \
    -e '0,/^%files$/s//%check\n%meson_test -j1\n\n%files/'

# the date makes dnf replace an older build of the same version
rpmbuild -bb "$spec" --define "dist .fc$fedora.cb2000.$(date -u +%Y%m%d%H%M)"

mkdir -p dist
cp "$top"/RPMS/x86_64/libfprint-[0-9]*.rpm "dist/libfprint-cb2000.fc$fedora.x86_64.rpm"
chown -R --reference=. dist
