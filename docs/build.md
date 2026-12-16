---
layout: default
title: Build from Source — DEX OS
description: Complete build instructions for DEX OS — prerequisites, build steps, ISO assembly, and testing
body_class: build-page
---

<div class="container">
  <header class="page-header">
    <h1>Build DEX OS from Source</h1>
    <p class="page-subtitle">Complete build instructions for the DEX OS development ISO — from pristine Ubuntu 26.04 to bootable UEFI image.</p>
  </header>

  <section class="section">
    <div class="container">
      <h2>Prerequisites</h2>
      <div class="card">
        <h3>Host System</h3>
        <ul>
          <li><strong>OS:</strong> Ubuntu 24.04 LTS or 26.04 LTS (amd64)</li>
          <li><strong>Architecture:</strong> x86_64</li>
          <li><strong>Disk:</strong> 50 GB+ free space (SSD/NVMe recommended)</li>
          <li><strong>RAM:</strong> 8 GB+ (16 GB+ recommended for parallel builds)</li>
          <li><strong>CPU:</strong> 4+ cores (16+ for parallel squashfs/xorriso)</li>
          <li><strong>Virtualization:</strong> KVM/QEMU with OVMF for testing</li>
        </ul>
      </div>

      <div class="card">
        <h3>Required Packages</h3>
        <div class="code-block">
          <pre><code class="language-bash">sudo apt-get update
sudo apt-get install -y \
  g++ cmake make dpkg-dev \
  qt6-base-dev qt6-declarative-dev \
  qml6-module-qtquick qml6-module-qtquick-controls \
  qml6-module-qtquick-window qml6-module-qtqml-workerscript \
  qml6-module-qtquick-layouts qml6-module-qtquick-templates \
  librsvg2-bin curl ubuntu-keyring gpgv \
  squashfs-tools xorriso python3 cpio \
  qemu-system-x86 qemu-system-gui qemu-utils ovmf \
  kio-dev kio-extras kio-fuse \
  libkf6coreaddons-dev libkf6i18n-dev libkf6configwidgets-dev \
  libkf6itemviews-dev libkf6widgetsaddons-dev libkf6filemetadata-dev \
  libkf6kio-dev libkf6config-dev libkf6widgets-dev \
  libkf6iconthemes-dev libkf6service-dev libkf6completion-dev \
  libkf6textwidgets-dev libkf6sonnet-dev libkf6syntaxhighlighting-dev \
  libkf6kcmutils-dev libkf6newstuff-dev libkf6parts-dev \
  libkf6kiofilewidgets-dev libkf6wallet-dev libkf6su-dev \
  libkf6crash-dev libkf6dbusaddons-dev libkf6globalaccel-dev \
  libkf6notifications-dev libkf6solid-dev libkf6networkmanagerqt-dev \
  libkf6bluezqt-dev libkf6pulseaudioqt-dev \
  libkf6kdeclarative-dev libkf6kquickcontrols-dev \
  libkf6kquickcontrolsaddons-dev</code></pre>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Build Steps</h2>

      <div class="steps">
        <li>
          <span class="step-number">1</span>
          <div class="step-content">
            <h3>Clone Repository</h3>
            <pre><code class="language-bash">git clone https://github.com/Dandusnehith/dex-os.git
cd dex-os</code></pre>
          </div>
        </li>

        <li>
          <span class="step-number">2</span>
          <div class="step-content">
            <h3>Build Desktop Package</h3>
            <p>Compiles all native applications, runs CTest, builds DEB package, rasterizes wallpaper.</p>
            <pre><code class="language-bash">bash scripts/build-desktop.sh</code></pre>
            <p>Expected output: <code>~/dex-build/desktop/dex-desktop_0.2.0_amd64.deb</code> and <code>3840x2160.png</code></p>
          </div>
        </li>

        <li>
          <span class="step-number">3</span>
          <div class="step-content">
            <h3>Fetch Signed Base Media</h3>
            <p>Downloads Kubuntu 26.04.1 ISO, verifies GPG signature and SHA-256.</p>
            <pre><code class="language-bash">bash scripts/fetch-media.sh</code></pre>
            <p>Downloads to <code>~/dex-build/media/kubuntu-26.04.1-desktop-amd64.iso</code></p>
          </div>
        </li>

        <li>
          <span class="step-number">4</span>
          <div class="step-content">
            <h3>Assemble DEX ISO (requires root)</h3>
            <p>Extracts base ISO, installs DEX package, applies branding, rebuilds squashfs, reassembles ISO with DEX branding.</p>
            <pre><code class="language-bash">sudo bash scripts/remaster.sh ~/dex-build</code></pre>
            <p>Output: <code>~/dex-build/dex-os-0.2-amd64.iso</code> (5.2 GB) with SHA-256 file.</p>
          </div>
        </li>

        <li>
          <span class="step-number">5</span>
          <div class="step-content">
            <h3>Verify ISO</h3>
            <pre><code class="language-bash">sha256sum ~/dex-build/dex-os-0.2-amd64.iso
# Should match: 565102e641a4ba8d132a8a01189c129d933e69a3ca6b0b5ad2196725cee14b7b</code></pre>
          </div>
        </li>

        <li>
          <span class="step-number">6</span>
          <div class="step-content">
            <h3>Test in VM</h3>
            <p>Quick test with QEMU/KVM (OVMF UEFI):</p>
            <pre><code class="language-bash">bash scripts/qemu-launch-10g.sh live</code></pre>
            <p>Or for installation test with 10 GB disk:</p>
            <pre><code class="language-bash">bash scripts/qemu-launch-10g.sh install</code></pre>
          </div>
        </li>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Output Artifacts</h2>
      <table class="table-container">
        <thead>
          <tr>
            <th>Artifact</th>
            <th>Location</th>
            <th>Description</th>
          </thead>
          <tbody>
            <tr>
              <td><code>dex-os-0.2-amd64.iso</code></td>
              <td><code>~/dex-build/</code></td>
              <td>Bootable UEFI ISO (5.2 GB)</td>
            </tr>
            <tr>
              <td><code>dex-os-0.2-amd64.iso.sha256</code></td>
              <td><code>~/dex-build/</code></td>
              <td>SHA-256 checksum</td>
            </tr>
            <tr>
              <td><code>dex-os-0.2-amd64.packages.tsv</code></td>
              <td><code>~/dex-build/</code></td>
              <td>Full package inventory (2,282 packages)</td>
            </tr>
            <tr>
              <td><code>dex-desktop_0.2.0_amd64.deb</code></td>
              <td><code>~/dex-build/desktop/</code></td>
              <td>DEX desktop package (apps + branding)</td>
            </tr>
            <tr>
              <td><code>3840x2160.png</code></td>
              <td><code>~/dex-build/desktop/</code></td>
              <td>Rasterized Strata wallpaper (4K)</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Branding Applied by remaster.sh</h2>
      <table class="table-container">
        <thead>
          <tr>
            <th>Component</th>
            <th>Before</th>
            <th>After (DEX)</th>
          </thead>
          <tbody>
            <tr>
              <td>OS Release (<code>/usr/lib/os-release</code>)</td>
              <td><code>NAME="Ubuntu"</code><br><code>PRETTY_NAME="Ubuntu 26.04.1 LTS"</code><br><code>ID=ubuntu</code></td>
              <td><code>NAME="DEX OS"</code><br><code>PRETTY_NAME="DEX OS Development"</code><br><code>ID=dexos</code></td>
            </tr>
            <tr>
              <td>LSB Release (<code>/etc/lsb-release</code>)</td>
              <td><code>DISTRIB_ID=Ubuntu</code><br><code>DISTRIB_DESCRIPTION="Ubuntu 26.04.1 LTS"</code></td>
              <td><code>DISTRIB_ID=Dexos</code><br><code>DISTRIB_DESCRIPTION="DEX OS Development"</code></td>
            </tr>
            <tr>
              <td>GRUB Menu</td>
              <td>"Try or Install Kubuntu"<br>"Kubuntu (safe graphics)"</td>
              <td>"Try or Install DEX OS"<br>"DEX OS (safe graphics)"</td>
            </tr>
            <tr>
              <td>Plymouth Boot Splash</td>
              <td>Kubuntu spinner + logo</td>
              <td>DEX spinner + DEX watermark (SVG logo)</td>
            </tr>
            <tr>
              <td>SDDM Login Greeter</td>
              <td>Kubuntu wallpaper + logo</td>
              <td>DEX Strata wallpaper + DEX logo</td>
            </tr>
            <tr>
              <td>Calamares Installer</td>
              <td>"Install Kubuntu"<br>Kubuntu branding/logo/slideshow</td>
              <td>"Install DEX OS"<br>DEX banner/logo/slideshow</td>
            </tr>
            <tr>
              <td>Desktop Shortcuts</td>
              <td>"Install Kubuntu" on desktop</td>
              <td>"Install DEX OS" on desktop<br>Kubuntu shortcuts removed</td>
            </tr>
            <tr>
              <td>Volume Label (ISO)</td>
              <td><code>Kubuntu 26.04.1 LTS amd64</code></td>
              <td><code>DEX_OS_02_AMD64</code></td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Testing Checklist</h2>
      <ul class="checklist">
        <li>ISO boots in UEFI mode (VMware, QEMU, VirtualBox, bare metal)</li>
        <li>GRUB shows "Try or Install DEX OS" and "DEX OS (safe graphics)"</li>
        <li>Plymouth shows DEX spinner + watermark (not Kubuntu logo)</li>
        <li>Live desktop loads: Plasma 6 Wayland, DEX wallpaper, DEX top bar, DEX dock</li>
        <li>SDDM login shows DEX wallpaper + DEX logo</li>
        <li>"Install DEX OS" shortcut launches Calamares branded for DEX</li>
        <li>Calamares shows DEX banner, DEX logo, DEX slideshow</li>
        <li>Install completes on blank disk (auto-partition GPT + EFI + ext4)</li>
        <li>Post-install reboot (ISO ejected) boots from disk</li>
        <li>Installed OS shows DEX wallpaper, DEX top bar, DEX dock</li>
        <li>DEX Monitor launches from app launcher</li>
        <li>DEX Terminal launches from dock</li>
        <li>NetworkManager shows connected (virtio NIC)</li>
        <li>PipeWire audio functional</li>
        <li><code>systemctl --failed</code> shows no failed units</li>
        <li><code>cat /etc/os-release</code> shows <code>ID=dexos</code>, <code>NAME="DEX OS"</code></li>
        <li><code>cat /etc/lsb-release</code> shows <code>DISTRIB_ID=Dexos</code></li>
      </ul>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Common Issues</h2>
      <details>
        <summary><strong>QEMU: "Could not access KVM kernel module: Permission denied"</strong></summary>
        <p>Add your user to the <code>kvm</code> group and re-login:</p>
        <pre><code class="language-bash">sudo usermod -aG kvm $USER
newgrp kvm  # or log out/in</code></pre>
      </details>

      <details>
        <summary><strong>remaster.sh: "Root needed to preserve live filesystem ownership"</strong></summary>
        <p>Run with <code>sudo</code>. The script uses <code>chroot</code> and <code>dpkg</code> which require root.</p>
      </details>

      <details>
        <summary><strong>ISO too large for USB (4 GB limit on FAT32)</strong></summary>
        <p>The DEX ISO is 5.2 GB. Format USB as exFAT or NTFS, or use a tool like Ventoy that supports large ISOs.</      </details>

      <details>
        <summary><strong>Calamares fails with "No disks found"</strong></summary>
        <p>Ensure the VM has a virtual disk attached (NVMe or virtio). The disk must be visible as <code>/dev/vda</code> or <code>/dev/nvme0n1</code>.</p>
      </details>

      <details>
        <summary><strong>Build fails with "Package qt6-base-dev not found"</strong></summary>
        <p>Ensure you're on Ubuntu 24.04+ or 26.04. Add <code>universe</code> repository: <code>sudo add-apt-repository universe && sudo apt update</code>.</p>
      </details>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>CI/CD Pipeline</h2>
      <p>The <code>.github/workflows/release.yml</code> workflow builds the ISO automatically on tag push:</p>
      <div class="code-block">
        <pre><code class="language-yaml"># Trigger
git tag v0.2.0
git push origin v0.2.0

# Workflow:
# 1. Checkout code
# 2. Install dependencies (Ubuntu 24.04 runner)
# 3. Run scripts/build-desktop.sh
# 4. Run scripts/fetch-media.sh
# 5. Run sudo scripts/remaster.sh ~/dex-build
# 6. Verify ISO checksum
# 7. Upload ISO as release artifact
# 8. Create GitHub Release with auto-generated notes</code></pre>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container text-center">
      <h2>Ready to Build?</h2>
      <p class="lead">Clone the repo and follow the steps above. The entire process takes ~30 minutes on a modern machine.</p>
      <a href="https://github.com/Dandusnehith/dex-os" class="btn btn--primary btn--large" target="_blank" rel="noopener">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 0C5.374 0 0 5.373 0 12c0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23A11.509 11.509 0 0112 5.803c1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 1.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576C20.566 21.797 24 17.3 24 12c0-6.627-5.373-12-12-12z"/></svg>
        View Repository
      </a>
    </div>
  </section>
</div>