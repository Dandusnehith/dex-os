# Running DEX OS in VMware Workstation / Fusion / Player

Use the development ISO and its matching `.sha256` file. Earlier 0.2 images
have different digests. The R2 image is in `dist/graphite-r2/` on the
Windows builder or `~/dex-build/next/` after a fresh source build.

## Quick-start VM settings (Workstation 17+, Fusion 13+, Player 17+)

| Setting | Value |
|---|---|
| **Guest OS** | **Ubuntu 64-bit** (or **Other Linux 6.x kernel 64-bit**) |
| **Firmware type** | **UEFI** (BIOS/CSM not tested) |
| **Secure Boot** | **Disabled** (the ISO is not signed with Microsoft keys) |
| **CPUs** | 4 vCPU (2 cores × 2 threads minimum; 4+ recommended) |
| **Memory** | 4096 MB minimum; 8192 MB recommended |
| **Graphics** | 3D acceleration **enabled**; 2 GB video memory |
| **Network** | **NAT** (bridged works too) |
| **Disk** | New 40 GB **NVMe** (SCSI also works); **do not** use the ISO as the disk |
| **CD/DVD** | **Connect at power on** → **Use ISO image** → select `dex-os-0.2-amd64.iso` |
| **USB controller** | USB 3.1 (xHCI) |
| **Sound** | HD Audio |
| **Display** | Single monitor; auto-fit guest enabled |

### VMX snippet (advanced users)

```vmx
.encoding = "UTF-8"
config.version = "8"
virtualHW.version = "20"
guestOS = "ubuntu-64"
firmware = "efi"
uefi.secureBoot.enabled = "FALSE"
numvcpus = "4"
cpuid.coresPerSocket = "2"
memsize = "4096"
svga.vramSize = "2147483648"
mks.enable3d = "TRUE"
ethernet0.virtualDev = "vmxnet3"
ethernet0.connectionType = "nat"
scsi0.virtualDev = "pvscsi"
scsi0:0.present = "TRUE"
scsi0:0.fileName = "dex-os.vmdk"
scsi0:0.size = "41943040"
ide1:0.present = "TRUE"
ide1:0.deviceType = "cdrom-image"
ide1:0.fileName = "/full/path/to/dex-os-0.2-amd64.iso"
ide1:0.startConnected = "TRUE"
usb.present = "TRUE"
usb.virtualDev = "ehci"
ehci.present = "TRUE"
sound.virtualDev = "hdaudio"
```

Save as `dex-os.vmx` and open in Workstation / Fusion / Player.

## Boot flow

1. Power on → VMware UEFI shell appears briefly → **GRUB menu** titled “DEX OS”.
2. Select **Install DEX OS** on Coast installer media, or **Try or Install DEX OS** on Graphite R2.
3. Plymouth shows the **DEX OS spinner + watermark** (not Kubuntu).
4. Live desktop loads: **Plasma 6 Wayland**, top bar, bottom dock, Strata wallpaper.
5. If the installer did not open automatically, use **Install DEX OS** on the desktop.
6. After install finishes, **shut down**, **disconnect the ISO**, power on again.
7. Boots from the virtual NVMe disk into the installed DEX OS desktop.

## Known VMware-specific behaviour

| Area | Notes |
|---|---|
| **open-vm-tools** | Pre-installed. Clipboard, drag-and-drop, dynamic resolution work once the desktop starts. |
| **3D / OpenGL** | `virgl` / `llvmpipe` path. Plasma compositor starts on Wayland; if you see flicker, disable 3D acceleration as a workaround. |
| **Secure Boot** | Must stay **off** until we ship a shim-signed bootloader. |
| **Audio** | PipeWire → VMware HD Audio → host. Works out of the box. |
| **Shared folders** | `vmhgfs-fuse` mounts appear under `/mnt/hgfs/` after login. |
| **Nested virt** | Enable “Virtualize Intel VT-x/EPT or AMD-V/RVI” in the VM settings if you want to run KVM inside the guest. |

## Troubleshooting

- **Stuck at UEFI shell** → Firmware type is still BIOS; recreate VM with **UEFI**.
- **GRUB not shown / black screen** → Increase video RAM to 2 GB, enable 3D, or add `nomodeset` via GRUB “safe graphics” entry.
- **Calamares “no disks found”** → Disk controller must be **NVMe** or **PVSCSI** (not legacy LSI Logic / BusLogic).
- **Network not coming up** → Ensure `ethernet0.virtualDev = "vmxnet3"`; `systemctl restart systemd-networkd` inside the live session.

## Verified host versions

- VMware Workstation 17.5+ (Windows / Linux)
- VMware Fusion 13.5+ (macOS Intel & Apple Silicon via Rosetta)
- VMware Player 17.5+ (free, Windows / Linux)
- ESXi 8.0 U2+ (passthrough not required)

No other host hypervisors (VirtualBox, Parallels, Hyper-V) are tested for this build.
