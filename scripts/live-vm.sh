#!/usr/bin/env bash
# No writable disk is attached. GTK/WSLg is required for the interactive view.
set -euo pipefail
iso=$(realpath "${1:?Specify the DEX ISO}")
[[ -f $iso ]]
fw=/usr/share/OVMF
session=$(mktemp -d)
cp "$fw/OVMF_VARS_4M.fd" "$session/vars.fd"
exec qemu-system-x86_64 -name "DEX OS live verification" \
    -machine q35,accel=kvm:tcg -m 4096 -smp 4 \
    -drive "if=pflash,format=raw,readonly=on,file=$fw/OVMF_CODE_4M.fd" \
    -drive "if=pflash,format=raw,file=$session/vars.fd" \
    -cdrom "$iso" -boot d -vga virtio -nic user,model=virtio-net-pci \
    -display gtk
