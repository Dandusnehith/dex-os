---
layout: default
title: Download DEX OS
description: Download DEX OS 0.2 Development ISO — UEFI-only, 5.2 GB, SHA-256 verified
body_class: download-page
---

<div class="container">
  <header class="page-header">
    <h1>Download DEX OS 0.2</h1>
    <p class="page-subtitle">UEFI-only ISO, 5.2 GB, SHA-256 verified. Ready for VMware, QEMU, or bare metal.</p>
  </header>

  <section class="download-card">
    <div class="download-info">
      <h2>DEX OS 0.2 Development ISO</h2>
      <ul class="download-meta">
        <li>
          <strong>Version:</strong> 0.2 (Development)
        </li>
        <li>
          <strong>Size:</strong> 5.2 GB (5,230,428,160 bytes)
        </li>
        <li>
          <strong>Architecture:</strong> x86_64 (UEFI only)
        </li>
        <li>
          <strong>SHA-256:</strong>
          <code>565102e641a4ba8d132a8a01189c129d933e69a3ca6b0b5ad2196725cee14b7b</code>
        </li>
        <li>
          <strong>Base:</strong> Ubuntu 26.04.1 LTS (Resolute Raccoon)
        </li>
        <li>
          <strong>Desktop:</strong> Plasma 6 on Wayland (KWin)
        </li>
        <li>
          <strong>Framework:</strong> Qt 6.10, QML
        </li>
      </ul>
    </div>

    <div class="download-actions">
      <a href="https://github.com/Dandusnehith/dex-os/releases" class="btn btn--primary btn--large" target="_blank" rel="noopener">
        <svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M19 9h-4V3H9v6H5l7 7 7-7zM5 18v2h14v-2H5z"/></svg>
        Download from GitHub Releases
      </a>
      <a href="{{ '/build/' | relative_url }}" class="btn btn--secondary btn--large">Build from Source</a>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Installation Methods</h2>
      <div class="grid grid--2">
        <article class="card">
          <div class="card__icon">🖥️</div>
          <h3 class="card__title">VMware Workstation / Fusion / Player</h3>
          <p class="card__description">Recommended for first-time users. Full 3D acceleration support.</p>
          <a href="{{ '/download/vmware' | relative_url }}" class="btn btn--secondary">VMware Guide</a>
        </article>

        <article class="card">
          <div class="card__icon">⚡</div>
          <h3 class="card__title">QEMU/KVM (Linux)</h3>
          <p class="card__description">Native Linux virtualization with KVM acceleration. Includes launch script.</p>
          <a href="{{ '/download/qemu' | relative_url }}" class="btn btn--secondary">QEMU Guide</a>
        </article>

        <article class="card">
          <div class="card__icon">💾</div>
          <h3 class="card__title">Bare Metal (USB)</h3>
          <p class="card__description">Write ISO to USB drive and boot on physical hardware. UEFI only.</p>
          <a href="{{ '/download/bare-metal' | relative_url }}" class="btn btn--secondary">Bare Metal Guide</a>
        </article>

        <article class="card">
          <div class="card__icon">☁️</div>
          <h3 class="card__title">Cloud / VPS</h3>
          <p class="card__description">Deploy on cloud providers that support custom ISO upload (Vultr, DigitalOcean, etc.)</p>
          <a href="{{ '/download/cloud' | relative_url }}" class="btn btn--secondary">Cloud Guide</a>
        </article>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Quick Start (VMware)</h2>
      <ol class="steps">
        <li>
          <span class="step-number">1</span>
          <div class="step-content">
            <h3>Download ISO</h3>
            <p>Download <code>dex-os-0.2-amd64.iso</code> from <a href="https://github.com/Dandusnehith/dex-os/releases">GitHub Releases</a>. Verify SHA-256:</p>
            <pre><code>sha256sum dex-os-0.2-amd64.iso
# Should output: 565102e641a4ba8d132a8a01189c129d933e69a3ca6b0b5ad2196725cee14b7b</code></pre>
          </div>
        </li>
        <li>
          <span class="step-number">2</span>
          <div class="step-content">
            <h3>Create VM</h3>
            <ul>
              <li>Guest OS: <strong>Ubuntu 64-bit</strong></li>
              <li>Firmware: <strong>UEFI</strong> (Secure Boot: <strong>DISABLED</strong>)</li>
              <li>4 vCPU, 4 GB RAM, 2 GB VRAM, 3D acceleration <strong>ON</strong></li>
              <li>40 GB <strong>NVMe</strong> disk</li>
              <li>Attach ISO as CD/DVD — <strong>Connect at power on</strong></li>
            </ul>
          </div>
        </li>
        <li>
          <span class="step-number">3</span>
          <div class="step-content">
            <h3>Boot &amp; Install</h3>
            <p>Select <strong>"Try or Install DEX OS"</strong> at GRUB → Desktop loads → Click <strong>"Install DEX OS"</strong> shortcut → Calamares installer</p>
          </div>
        </li>
        <li>
          <span class="step-number">4</span>
          <div class="step-content">
            <h3>Complete</h3>
            <p>Power off → <strong>Disconnect ISO</strong> → Power on → Boots from virtual disk into DEX OS desktop</p>
          </div>
        </li>
      </ol>
    </div>
  </section>

  <section class="section section--verified">
    <div class="container">
      <h2>Verified Checksums</h2>
      <p>Always verify your download:</p>
      <div class="code-block">
        <pre><code class="language-bash"># Linux / macOS / WSL
sha256sum dex-os-0.2-amd64.iso

# Windows PowerShell
Get-FileHash dex-os-0.2-amd64.iso -Algorithm SHA256</code></pre>
      </div>
      <p><strong>Expected:</strong> <code>565102e641a4ba8d132a8a01189c129d933e69a3ca6b0b5ad2196725cee14b7b</code></p>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>System Requirements</h2>
      <div class="grid grid--2">
        <article class="card">
          <h3>Minimum</h3>
          <ul>
            <li>CPU: x86_64 (2 cores)</li>
            <li>RAM: 2 GB</li>
            <li>Disk: 20 GB</li>
            <li>GPU: OpenGL 3.3+ / Vulkan 1.1+</li>
            <li>UEFI firmware (no CSM/BIOS)</li>
          </ul>
        </article>
        <article class="card card--highlight">
          <h3>Recommended</h3>
          <ul>
            <li>CPU: 4+ cores (Intel 12th gen+ / AMD Zen 3+)</li>
            <li>RAM: 8 GB+</li>
            <li>Disk: 50 GB+ NVMe</li>
            <li>GPU: Intel Arc / AMD RDNA2 / NVIDIA RTX 30-series+</li>
            <li>UEFI with Secure Boot disabled</li>
          </ul>
        </article>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Known Limitations (Development Build)</h2>
      <ul class="checklist">
        <li>Secure Boot not supported (ISO not Microsoft-signed)</li>
        <li>NVIDIA proprietary drivers not pre-installed (install via DEX Store after install)</li>
        <li>Wi-Fi firmware for some cards may need manual install</li>
        <li>HiDPI fractional scaling experimental</li>
        <li>OEM install mode not tested</li>
        <li>Encrypted LVM install not tested</li>
      </ul>
    </div>
  </section>
</div>