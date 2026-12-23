#!/bin/bash
# usage: ./install.sh [package.rpm], without a package it downloads the latest release
set -euo pipefail

repo=https://github.com/oyogi/galaxy-book-fingerprint-fedora

say() {
    case ${LC_ALL:-${LC_MESSAGES:-${LANG:-}}} in
        pt*) printf '%s\n' "$2" ;;
        *) printf '%s\n' "$1" ;;
    esac
}

fail() {
    say "$1" "$2" >&2
    exit 1
}

has_reader() {
    local device
    for device in /sys/bus/usb/devices/*; do
        if grep -qsx 2df0 "$device/idVendor" && grep -qsx 0003 "$device/idProduct"; then
            return
        fi
    done
    return 1
}

# in a function, so that a download cut short runs nothing
main() {
    local package=${1:-} fedora restart_failed=no

    if [[ -e /run/ostree-booted ]] || ! command -v dnf >/dev/null; then
        fail "This needs a Fedora that installs packages with dnf, such as Workstation or KDE." \
            "Isto precisa de um Fedora que instala pacotes com o dnf, como o Workstation ou o KDE."
    fi
    if ! has_reader; then
        fail "This computer does not have the fingerprint reader this driver is for (USB 2df0:0003)." \
            "Este computador não tem o leitor de digital que este driver atende (USB 2df0:0003)."
    fi

    if [[ -z $package ]]; then
        fedora=$(rpm -E %fedora)
        tmp=$(mktemp -d)
        trap 'rm -rf "$tmp"' EXIT
        package=$tmp/libfprint-cb2000.rpm
        if ! curl -fsSL -o "$package" "$repo/releases/latest/download/libfprint-cb2000.fc$fedora.x86_64.rpm"; then
            fail "Could not download the package for Fedora $fedora. See the available ones at $repo/releases" \
                "Não consegui baixar o pacote para o Fedora $fedora. Veja os disponíveis em $repo/releases"
        fi
    fi

    say "Installing the driver. Type your password if asked." \
        "Instalando o driver. Digite sua senha, se for pedida."
    sudo -v
    # the lock of an earlier install would refuse a new version
    sudo dnf install -y --setopt=disable_excludes='*' "$package" fprintd fprintd-pam
    # fedora updates would replace the driver without this lock
    sudo dnf -q versionlock delete libfprint >/dev/null 2>&1 || true
    sudo dnf -q versionlock add libfprint >/dev/null
    # fprintd may still be running with the old library
    sudo systemctl try-restart fprintd 2>/dev/null || restart_failed=yes

    if ! sudo authselect enable-feature with-fingerprint >/dev/null; then
        fail "The driver is installed, but the fingerprint login could not be turned on." \
            "O driver foi instalado, mas não consegui ativar o login com a digital."
    fi

    echo
    if [[ $restart_failed == yes ]]; then
        say "The driver is installed, but fprintd could not be restarted. Restart the computer before adding a finger." \
            "O driver foi instalado, mas não consegui reiniciar o fprintd. Reinicie o computador antes de cadastrar a digital." >&2
        return
    fi
    say "Done! Now add your finger in Settings, on the Users page." \
        "Pronto! Agora cadastre seu dedo nas Configurações, na página Usuários."
    say "The reader is the power button: rest your finger on it, without pressing." \
        "O leitor é o botão de ligar: encoste o dedo nele, sem apertar."
}

main "$@"
