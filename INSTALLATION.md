# DEX OS development image — VM installation

This guide applies to `dist/dex-os-development-amd64.iso`, SHA-256
`75283684e6df5e5b32d8e4b570f1ed4f6b95e128e895abc399ac74bf63503880`.
On Windows, check the file with `Get-FileHash dist/dex-os-development-amd64.iso`.

1. Use a disposable amd64 UEFI VM. The tested geometry is Q35, 4 virtual
   CPUs, 4096 MiB RAM, virtio graphics, one empty 40 GiB virtio disk and the
   development ISO attached as a DVD. The firmware uses private OVMF variables.
2. At GRUB choose **Try or Install DEX OS**. The live chooser still says
   **Kubuntu**. Choose **Try Kubuntu** for a live desktop or **Install Kubuntu**
   for the graphical Calamares installer.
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
