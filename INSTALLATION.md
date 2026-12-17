# DEX OS Coast — x86-64 installation

For the earlier Graphite R2 release, follow the [download and joining instructions](https://dandusnehith.github.io/dex-os/download/).
Check `Get-FileHash dex-os-0.2-amd64.iso` against the `.sha256`
file that accompanies the same build.

## Live USB on an Intel or AMD PC

The `amd64` filename means the x86-64 instruction set, including Intel
Core i9 and Core Ultra 9. Use the full ISO, not individual release parts.
This is a development image. Physical hardware testing is still pending.

1. Back up your data. If Windows device encryption is on, have its recovery
   key available before changing firmware settings.
2. In Rufus, select an expendable **8 GB or larger USB drive** by name and
   capacity. Select the ISO and choose DD image mode if prompted. Writing
   the image erases that USB drive.
3. Use the PC's one-time UEFI boot picker to choose the USB. Secure Boot
   has not been validated. Select **Try DEX OS** for a hardware check.
   Verify graphics, keyboard, touchpad, audio, Wi-Fi and storage detection.
   If graphics fail, try **Try DEX OS (safe graphics)**.
4. For a dedicated installation, use a separate blank target disk.
   Open **Install DEX OS** and review the target model and size. The installer
   checks for 25 GiB of storage and 3 GiB of memory; allow at least 40 GiB
   and 4 GiB respectively. **Erase disk deletes every partition on the
   selected disk, including Windows and recovery partitions.** If your only
   disk contains Windows you want to keep, stop at the live desktop.
5. After installation, remove the USB when prompted. The installed GRUB menu
   automatically starts DEX OS after eight seconds. The installer is only
   automatically opened by the installer entry on live media.

## QEMU installation

1. Use a disposable amd64 UEFI VM. The tested geometry is Q35, 4 virtual
   CPUs, 4096 MiB RAM, virtio graphics, one empty 40 GiB virtio disk and the
   development ISO attached as a DVD. The firmware uses private OVMF variables.
2. On Coast installer media select **Install DEX OS** to open Calamares
   automatically, or **Try DEX OS** to explore the desktop first. For
   graphics trouble use **Try DEX OS (safe graphics)**. The earlier Graphite
   R2 menu says **Try or Install DEX OS**. From any live desktop, open
   **Install DEX OS** to start the installer manually.
3. Choose language, timezone, keyboard and installation options. On the
   partition page, check the selected device. In the documented VM it is
   **vda – 40.00 GiB (/dev/vda)** or **/dev/nvme0n1** for an emulated
   NVMe device. Use **Erase disk** only on that blank
   disposable virtual disk. Review the EFI and root partitions in the summary.
4. Set a user name and password. Review the summary and confirm **Install Now**.
   Wait for the installer to report success before rebooting.
5. Disconnect the virtual DVD before testing the installed boot. Preserve
   the same firmware variables and virtual disk. In the repository launcher,
   this is `reboot` mode; see [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md).

Dual boot and physical partitioning have not been validated.
[TEST_RESULTS.md](TEST_RESULTS.md) records which VM gates passed.
