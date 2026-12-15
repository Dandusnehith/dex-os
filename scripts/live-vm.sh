#!/usr/bin/env bash
# Default: diskless live boot. Install/reboot modes use a private qcow2.
set -euo pipefail
iso=$(realpath "${1:?Specify the DEX ISO}")
[[ -f $iso ]]
fw=/usr/share/OVMF
mode=${2:-live}
session=${DEX_VM_DIR:-$(mktemp -d)}
extra=()
case $mode in
    live) extra+=(-cdrom "$iso" -boot order=d) ;;
    install)
        [[ ! -e "$session/target.qcow2" ]] || { echo "Install requires a new VM directory" >&2; exit 1; }
        qemu-img create -f qcow2 "$session/target.qcow2" 40G
        extra+=(-cdrom "$iso" -boot once=d,order=c) ;;
    reboot) [[ -f "$session/target.qcow2" && -f "$session/vars.fd" ]] || exit 1 ;;
    *) echo "Expected live, install or reboot" >&2; exit 2 ;;
esac
if [[ $mode != live ]]; then
    extra+=(-drive "file=$session/target.qcow2,format=qcow2,if=virtio")
fi
if [[ ! -e "$session/vars.fd" ]]; then cp "$fw/OVMF_VARS_4M.fd" "$session/vars.fd"; fi
echo "VM state and QMP socket: $session"
accel=tcg
cpu=max
if [[ -r /dev/kvm && -w /dev/kvm ]]; then
    accel=kvm
    cpu=host
fi
exec qemu-system-x86_64 -name "DEX OS live verification" \
    -machine "q35,accel=$accel" -cpu "$cpu" -m 4096 -smp 4 \
    -drive "if=pflash,format=raw,readonly=on,file=$fw/OVMF_CODE_4M.fd" \
    -drive "if=pflash,format=raw,file=$session/vars.fd" \
    "${extra[@]}" -vga virtio -nic user,model=virtio-net-pci \
    -device qemu-xhci -device usb-tablet \
    -qmp "unix:$session/qmp.sock,server=on,wait=off" \
    -serial "file:$session/serial.log" -display "${DEX_DISPLAY:-gtk}"
