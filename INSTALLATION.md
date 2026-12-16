# DEX OS development image — VM installation

Follow the [download and joining instructions](https://dandusnehith.github.io/dex-os/download/).
Check `Get-FileHash dex-os-0.2-amd64.iso` against the `.sha256`
file that accompanies the same build.

1. Use a disposable amd64 UEFI VM. The tested geometry is Q35, 4 virtual
   CPUs, 4096 MiB RAM, virtio graphics, one empty 40 GiB virtio disk and the
   development ISO attached as a DVD. The firmware uses private OVMF variables.
2. At GRUB choose **Try or Install DEX OS**. When the live desktop appears,
   open **Install DEX OS** to start Calamares.
3. Choose language, timezone, keyboard and installation options. On the
   partition page, check the selected device. In the documented VM it is
   **vda – 40.00 GiB (/dev/vda)**. Use **Erase disk** only on that blank
   disposable virtual disk. Review the EFI and root partitions in the summary.
4. Set a user name and password. Review the summary and confirm **Install Now**.
   Wait for the installer to report success before rebooting.
5. Disconnect the virtual DVD before testing the installed boot. Preserve
   the same firmware variables and virtual disk. In the repository launcher,
   this is `reboot` mode; see [BUILD_INSTRUCTIONS.md](BUILD_INSTRUCTIONS.md).

No USB-writing, host partitioning or dual-boot procedure is validated for
this build. [TEST_RESULTS.md](TEST_RESULTS.md) records which VM gates passed.
