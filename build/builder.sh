#!/usr/bin/env bash

set -euo pipefail

cd -- "$(dirname -- "$0")"

need() { command -v "$1" >/dev/null 2>&1 || fail "Missing dependency: $1"; }
fail() {
    echo "[!] $*" >&2
    return 1
}

export PATH="$HOME/.local/bin:$PATH"

if ! need nfpm; then
    need go || fail "Go is not installed"

    echo "[+] Installing nFPM..."

    mkdir -p "$HOME/.local/bin"
    GOBIN="$HOME/.local/bin" go install \
        github.com/goreleaser/nfpm/v2/cmd/nfpm@latest
else
    echo "[+] nFPM is already installed"
fi

need nfpm || fail "nFPM installation failed"

need install
need sed
need grep
need tar

mkdir -p ./packages

if [[ $1 == "--target" ]]; then
    case "$2" in 
        deb|debian)
            echo "[+] Generating Debian package"
            PKG_NAME="openssh-server" nfpm package --config nfpm.yaml --packager deb --target ./packages/
            ;;
        rpm|rhel)
            echo "[+] Generating RHEL package"
            PKG_NAME="openssh-server" nfpm package --config nfpm.yaml --packager rpm --target ./packages/
            ;;
        archlinux|arch)
            echo "[+] Generating Arch Linux package"
            PKG_NAME="openssh" nfpm package --config nfpm.yaml --packager archlinux --target ./packages/
            ;;
        *)
            echo "Error: Invalid package type or none specified"
            exit 1
    esac
else
    echo "[+] Generating all package files"
    PKG_NAME="openssh-server" nfpm package --config nfpm.yaml --packager deb --target ./packages/
    PKG_NAME="openssh-server" nfpm package --config nfpm.yaml --packager rpm --target ./packages/
    PKG_NAME="openssh" nfpm package --config nfpm.yaml --packager archlinux --target ./packages/

    mkdir -p ../deploy/roles/cipher/files
    cp ./packages/* ../deploy/roles/cipher/files/
fi

echo "[+] Done!"
