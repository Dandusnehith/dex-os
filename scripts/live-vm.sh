#!/usr/bin/env bash
# Default: diskless live boot. Install/reboot modes use a private qcow2.
set -euo pipefail
fw=/usr/share/OVMF
mode=${2:-live}
if [[ $mode != reboot ]]; then
    iso=$(realpath "${1:?Specify the DEX ISO}")
    [[ -f $iso ]]
fi
session=${DEX_VM_DIR:-$(mktemp -d)}
# Re-open installation media on the same private disk after a cancelled setup.
if [[ $mode == setup && ! -e "$session/target.qcow2" ]]; then mode=install; fi
extra=()
case $mode in
    live) extra+=(-cdrom "$iso" -boot order=d) ;;
    install)
        [[ ! -e "$session/target.qcow2" ]] || { echo "Install requires a new VM directory" >&2; exit 1; }
        case ${DEX_DISK_BUS:-virtio} in
            nvme|virtio) printf '%s\n' "${DEX_DISK_BUS:-virtio}" > "$session/disk-bus" ;;
            *) echo "Expected DEX_DISK_BUS=virtio or nvme" >&2; exit 2 ;;
        esac
        qemu-img create -f qcow2 "$session/target.qcow2" 40G
        extra+=(-cdrom "$iso" -boot once=d,order=c) ;;
    reboot) [[ -f "$session/target.qcow2" && -f "$session/vars.fd" ]] || exit 1 ;;
    setup)
        [[ -f "$session/target.qcow2" && -f "$session/vars.fd" ]] || exit 1
        extra+=(-cdrom "$iso" -boot once=d,order=c) ;;
    *) echo "Expected live, install, setup or reboot" >&2; exit 2 ;;
esac
if [[ $mode != live ]]; then
    if [[ -f "$session/disk-bus" && $(<"$session/disk-bus") == nvme ]]; then
        extra+=(-drive "file=$session/target.qcow2,format=qcow2,if=none,id=dexDisk"
                -device nvme,drive=dexDisk,serial=DEXCOAST0001)
    else
        extra+=(-drive "file=$session/target.qcow2,format=qcow2,if=virtio")
    fi
fi
if [[ ! -e "$session/vars.fd" ]]; then cp "$fw/OVMF_VARS_4M.fd" "$session/vars.fd"; fi
echo "VM state and QMP socket: $session"
accel=tcg
cpu=max
if [[ -r /dev/kvm && -w /dev/kvm ]]; then
    accel=kvm
    cpu=host
fi
# GTK's automatic zoom can feed its initial 640x480 window back to virtio
# as the guest's preferred mode. Size the window to the guest instead.
display=${DEX_DISPLAY:-gtk}
if [[ $display == gtk ]]; then display=gtk,zoom-to-fit=off; fi
video=(-vga virtio)
if [[ $display == gtk* ]]; then
    # WSLg's Wayland bridge can drop GTK on a guest mode switch. XWayland
    # handles those transitions without terminating the running VM.
    if [[ -n ${WSL_DISTRO_NAME:-} && -n ${DISPLAY:-} ]]; then
        export GDK_BACKEND=${GDK_BACKEND:-x11}
    fi
    # GTK stretches both axes independently in fullscreen. Give the guest
    # the monitor's aspect ratio while leaving room for a windowed view.
    width=1600
    height=900
    monitor=$(xrandr --listactivemonitors 2>/dev/null | awk '
        NR == 2 { first = $3 }
        $2 ~ /\*/ { primary = $3 }
        END { print primary ? primary : first }' || true)
    if [[ $monitor =~ ^([0-9]+)/[0-9]+x([0-9]+)/ ]]; then
        mw=${BASH_REMATCH[1]}
        mh=${BASH_REMATCH[2]}
        if (( mw >= 1024 && mh >= 720 )); then
            # Bochs VGA uses 8-pixel horizontal increments. Derive the
            # height from the rounded width, not from a separate scale.
            width=$(( mw * 7 / 10 / 8 * 8 ))
            (( width >= 1024 )) || width=1024
            (( width <= 3840 )) || width=3840
            if (( width * mh < 800 * mw )); then
                width=$(( (800 * mw / mh + 7) / 8 * 8 ))
            fi
            height=$(( (width * mh + mw / 2) / mw ))
        fi
    fi
    echo "QEMU guest display: ${width}x${height}"
    video=(-vga none -device "VGA,edid=on,vgamem_mb=64,xres=$width,yres=$height")
    if [[ ${DEX_FULLSCREEN:-0} == 1 ]]; then extra+=(-full-screen); fi
fi
exec qemu-system-x86_64 -name "DEX OS Coast" \
    -machine "q35,accel=$accel" -cpu "$cpu" -m 4096 -smp 4 \
    -drive "if=pflash,format=raw,readonly=on,file=$fw/OVMF_CODE_4M.fd" \
    -drive "if=pflash,format=raw,file=$session/vars.fd" \
    "${extra[@]}" "${video[@]}" -nic user,model=virtio-net-pci \
    -device qemu-xhci -device usb-tablet \
    -qmp "unix:$session/qmp.sock,server=on,wait=off" \
    -serial "file:$session/serial.log" -display "$display"
