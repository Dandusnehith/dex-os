#!/usr/bin/env bash
# QEMU launch for DEX OS with 10 GB preallocated disk
# Usage: ./qemu-launch-10g.sh [live|install|reboot]

set -euo pipefail

ISO="/home/dandu/dex-build/dex-os-0.2-amd64.iso"
VM_DIR="/home/dandu/dex-build/vm-10g"
DISK="$VM_DIR/target.qcow2"
FW="/usr/share/OVMF"
MODE="${1:-live}"

[[ -f "$ISO" ]] || { echo "ISO not found: $ISO" >&2; exit 1; }
[[ -f "$DISK" ]] || { echo "Disk not found: $DISK" >&2; exit 1; }
[[ -d "$VM_DIR" ]] || { echo "VM dir not found: $VM_DIR" >&2; exit 1; }

# Prepare OVMF vars
if [[ ! -f "$VM_DIR/vars.fd" ]]; then
    cp "$FW/OVMF_VARS_4M.fd" "$VM_DIR/vars.fd"
fi

# Build QEMU command
ACC=kvm
CPU=host
if [[ ! -r /dev/kvm || ! -w /dev/kvm ]]; then
    ACC=tcg
    CPU=qemu64
fi
QEMU_ARGS=(
    -name "DEX OS 10G"
    -machine q35,accel=$ACC
    -cpu $CPU
    -m 4096
    -smp 4
    -drive "if=pflash,format=raw,readonly=on,file=$FW/OVMF_CODE_4M.fd"
    -drive "if=pflash,format=raw,file=$VM_DIR/vars.fd"
    -drive "file=$DISK,format=qcow2,if=virtio"
    -vga virtio
    -nic user,model=virtio-net-pci
    -device qemu-xhci
    -device usb-tablet
    -qmp "unix:$VM_DIR/qmp.sock,server=on,wait=off"
    -serial "file:$VM_DIR/serial.log"
    -display gtk
)

case "$MODE" in
    live)
        QEMU_ARGS+=(-cdrom "$ISO" -boot order=d)
        ;;
    install)
        QEMU_ARGS+=(-cdrom "$ISO" -boot once=d,order=c)
        ;;
    reboot)
        # No CDROM, boot from disk
        ;;
    *)
        echo "Usage: $0 [live|install|reboot]" >&2
        exit 1
        ;;
esac

echo "Starting QEMU ($MODE)..."
echo "VM directory: $VM_DIR"
echo "QMP socket: $VM_DIR/qmp.sock"
echo "Serial log: $VM_DIR/serial.log"
exec qemu-system-x86_64 "${QEMU_ARGS[@]}"