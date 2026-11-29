#!/usr/bin/env sh
set -eu

if command -v sha256sum >/dev/null 2>&1; then
    checksum_command() { sha256sum; }
elif command -v shasum >/dev/null 2>&1; then
    checksum_command() { shasum -a 256; }
else
    printf '%s\n' 'Install sha256sum or shasum.' >&2
    exit 1
fi

cd "$(dirname "$0")"
destination=${1:-ref}
mkdir -p "$destination"
destination=$(cd "$destination" && pwd)
stage=$(mktemp -d "$destination/.download.XXXXXX")
trap 'rm -rf "$stage"' EXIT
trap 'exit 1' HUP INT TERM

verified() {
    digest=$(checksum_command < "$2") || return 1
    [ "${digest%% *}" = "$1" ]
}

download_file() {
    if verified "$2" "$3" 2>/dev/null; then
        return
    fi
    printf '\n==> Downloading %s\n' "${1##*/}" >&2
    wget -O "$stage/download" "$1"
    verified "$2" "$stage/download" || {
        printf 'Checksum mismatch for %s\n' "$1" >&2
        exit 1
    }
    mv "$stage/download" "$3"
}

download() {
    category=$1
    release=$2
    url=$3
    checksum=$4
    archive="$destination/$category.tar.gz"
    download_file "$url" "$checksum" "$archive"

    mkdir -p "$destination/$category"
    if [ ! -d "$destination/$category/$release" ]; then
        tar -xf "$archive" -C "$stage" \
            --exclude="$release/xhtml" --exclude="$release/diff-from-*" "$release"
        mv "$stage/$release" "$destination/$category/"
    fi
}

base=https://developer.arm.com/-/cdn-downloads/permalink
download isa_a64 ISA_A64_xml_A_profile-2026-09 \
    "$base/Exploration-Tools-A64-ISA/ISA_A64/ISA_A64_xml_A_profile-2026-09.tar.gz" \
    44cfb89c763c7eea8e59de0ad2221e3c012e6aa77899bd7f1c3e1f24537191d7
download sysreg SysReg_xml_A_profile-2026-09 \
    "$base/Exploration-Tools-Arm-Architecture-System-Registers/SysReg/SysReg_xml_A_profile-2026-09.tar.gz" \
    4b39dc702d0ef324444be5ca7d616a873ea5005a183b9d7be8a07a425225ac9f
