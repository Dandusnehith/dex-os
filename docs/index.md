---
layout: default
title: DEX OS
description: Premium minimalist Linux desktop OS — Ubuntu 26.04 LTS, Plasma 6/Wayland, Qt 6, original DEX Design System
---

<div class="hero">
  <div class="hero-content">
    <svg class="logo" viewBox="0 0 64 64" width="80" height="80" aria-hidden="true">
      <rect fill="#172332" width="64" height="64" rx="8"/>
      <path fill="#e5edf5" fill-rule="evenodd" d="M12 13h21l19 19-19 19H12l8-10V23zm16 10v18h3l9-9-9-9z"/>
      <path fill="#85baff" d="m44 13 12 12v-8l-4-4z"/>
    </svg>
    <h1>DEX OS</h1>
    <p class="tagline">Premium minimalist Linux desktop operating system</p>
    <p class="subtitle">Ubuntu 26.04 LTS · Plasma 6 / Wayland · Qt 6 · Original DEX Design System</p>
    <div class="hero-links">
      <a href="https://github.com/Dandusnehith/dex-os/releases" class="btn btn-primary">Download ISO</a>
      <a href="https://github.com/Dandusnehith/dex-os" class="btn btn-secondary">View on GitHub</a>
    </div>
    <div class="badges">
      <img src="https://img.shields.io/github/v/release/Dandusnehith/dex-os?label=Release&style=flat-square" alt="Release">
      <img src="https://img.shields.io/badge/GitHub%20Pages-Live-brightgreen?style=flat-square&logo=githubpages" alt="GitHub Pages">
      <img src="https://img.shields.io/badge/License-GPL--3.0--or--later-blue?style=flat-square" alt="License">
      <img src="https://img.shields.io/github/actions/workflow/status/Dandusnehith/dex-os/release.yml?label=ISO%20Build&style=flat-square" alt="Build">
    </div>
  </div>
</div>

<div class="section">
  <h2>Overview</h2>
  <p class="lead">
    DEX OS is a from-scratch Linux desktop distribution built on the <strong>Ubuntu 26.04 LTS</strong> foundation.
    It replaces the default Kubuntu branding and user experience with an original, cohesive
    <strong>DEX Design System</strong> — deep graphite surfaces, midnight blacks, refined silver accents,
    and subtle cool-blue highlights — across the entire desktop shell, installer, and first-party applications.
  </p>
  
  <div class="spec-grid">
    <div class="spec-card">
      <h3>Base</h3>
      <p>Ubuntu 26.04.1 LTS (Resolute Raccoon)</p>
    </div>
    <div class="spec-card">
      <h3>Desktop</h3>
      <p>Plasma 6 on Wayland (KWin)</p>
    </div>
    <div class="spec-card">
      <h3>Framework</h3>
      <p>Qt 6.10, QML</p>
    </div>
    <div class="spec-card">
      <h3>Architecture</h3>
      <p>x86_64 (UEFI only)</p>
    </div>
    <div class="spec-card">
      <h3>Installer</h3>
      <p>Calamares (DEX-branded)</p>
    </div>
    <div class="spec-card">
      <h3>Bootloader</h3>
      <p>GRUB 2 + systemd-boot (EFI)</p>
    </div>
  </div>
</div>

<div class="section">
  <h2>DEX Design System</h2>
  <p class="lead">
    Every pixel follows a unified design language — no borrowed assets, no emoji icons, no inconsistent spacing.
  </p>
  <div class="design-grid">
    <div class="design-card">
      <div class="design-icon">🎨</div>
      <h3>Palette</h3>
      <p>Graphite <code>#172332</code>, Midnight <code>#101720</code>, Silver <code>#dae4f0</code>, Accent Blue <code>#85baff</code></p>
    </div>
    <div class="design-card">
      <div class="design-icon">🔤</div>
      <h3>Typography</h3>
      <p>System UI, DejaVu Sans — clean, readable, consistent spacing and hierarchy</p>
    </div>
    <div class="design-card">
      <div class="design-icon">📐</div>
      <h3>Iconography</h3>
      <p>Original SVG mark + cohesive icon family — no emoji, no borrowed assets</p>
    </div>
    <div class="design-card">
      <div class="design-icon">🖼️</div>
      <h3>Wallpaper</h3>
      <p><em>Strata</em> — 4K SVG source, rasterized at build time</p>
    </div>
    <div class="design-card">
      <div class="design-icon">✨</div>
      <h3>Motion</h3>
      <p>Subtle, purposeful transitions — no gratuitous glassmorphism or random gradients</p>
    </div>
    <div class="design-card">
      <div class="design-icon">♿</div>
      <h3>Accessibility</h3>
      <p>WCAG AA contrast, scalable UI, keyboard-first navigation</p>
    </div>
  </div>
</div>

<div class="section">
  <h2>First-Party Application Suite</h2>
  <p class="lead">Native C++/Qt 6 applications — no Electron, no web wrappers.</p>
  <div class="apps-grid">
    <div class="app-card">
      <h4>DEX Monitor</h4>
      <p>Real-time memory visualization (reads <code>/proc/meminfo</code>)</p>
      <span class="status badge done">✅ Implemented</span>
    </div>
    <div class="app-card">
      <h4>DEX Files</h4>
      <p>Professional file manager — tabs, sidebar, previews, search, bookmarks</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Settings</h4>
      <p>Complete system configuration — display, network, sound, power, accounts, privacy</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Terminal</h4>
      <p>Tabbed terminal, profiles, keyboard shortcuts, GPU-accelerated rendering</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Store</h4>
      <p>Application discovery, install, update, remove — Flatpak + APT backend</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Calendar</h4>
      <p>Local event management, CalDAV sync, desktop integration</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Text</h4>
      <p>Syntax-highlighted editor, tabs, search, Git integration</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Screenshot</h4>
      <p>Region/window/screen capture, annotation, instant share</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Archive</h4>
      <p>Browse, extract, create archives — 7z, zip, tar, rar support</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
    <div class="app-card">
      <h4>DEX Clipboard</h4>
      <p>History with privacy controls, search, pinning, cross-device sync</p>
      <span class="status badge wip">🚧 In Development</span>
    </div>
  </div>
</div>

<div class="section">
  <h2>Verified Capabilities (Development Build 0.2)</h2>
  <ul class="checklist">
    <li>✅ Signed Ubuntu base media verification (gpgv + sha256)</li>
    <li>✅ Native <code>dex-monitor</code> compiles and runs (CTest: 2/2 pass)</li>
    <li>✅ DEX-branded live ISO assembled (xorriso, UEFI + BIOS El Torito)</li>
    <li>✅ UEFI boot → GRUB → Plymouth (DEX spinner/watermark) → Plasma Wayland</li>
    <li>✅ Calamares graphical install to blank 40 GiB virtio disk (GPT, EFI + ext4)</li>
    <li>✅ Installed reboot → Wayland desktop → DEX Monitor launch → Konsole launch</li>
    <li>✅ NetworkManager (virtio NIC), PipeWire audio, systemd services healthy</li>
    <li>✅ VMware Workstation (UEFI, Secure Boot off) + QEMU/KVM (OVMF, KVM accel)</li>
  </ul>
</div>

<div class="section">
  <h2>Quick Start</h2>
  <div class="steps">
    <div class="step">
      <div class="step-number">1</div>
      <div class="step-content">
        <h3>Download</h3>
        <p>Grab the latest <a href="https://github.com/Dandusnehith/dex-os/releases">ISO release</a> (5.2 GB, UEFI-only)</p>
      </div>
    </div>
    <div class="step">
      <div class="step-number">2</div>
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
    </div>
    <div class="step">
      <div class="step-number">3</div>
      <div class="step-content">
        <h3>Install</h3>
        <p>Boot → <strong>"Try or Install DEX OS"</strong> → Desktop shortcut <strong>"Install DEX OS"</strong> → Calamares</p>
      </div>
    </div>
    <div class="step">
      <div class="step-number">4</div>
      <div class="step-content">
        <h3>Boot</h3>
        <p>Power off → <strong>Disconnect ISO</strong> → Power on → Boots from virtual disk</p>
      </div>
    </div>
  </div>
  <p class="step-links">
    <a href="VMWARE_INSTALL.html" class="btn btn-secondary">Full VMware Guide</a>
    <a href="https://github.com/Dandusnehith/dex-os/blob/main/scripts/qemu-launch-10g.sh" class="btn btn-secondary">QEMU Launch Script</a>
  </p>
</div>

<div class="section">
  <h2>Build from Source</h2>
  <pre><code class="language-bash"># On Ubuntu 26.04 amd64 (WSL2 or bare metal)
sudo apt-get update
sudo apt-get install g++ cmake make dpkg-dev qt6-base-dev qt6-declarative-dev \
  qml6-module-qtquick qml6-module-qtquick-controls qml6-module-qtquick-window \
  qml6-module-qtqml-workerscript qml6-module-qtquick-layouts qml6-module-qtquick-templates \
  librsvg2-bin curl ubuntu-keyring gpgv squashfs-tools xorriso python3 \
  qemu-system-x86 qemu-system-gui qemu-utils ovmf cpio

bash scripts/build-desktop.sh      # Compile dex-monitor, run CTest
bash scripts/fetch-media.sh        # Download &amp; verify Kubuntu 26.04.1 ISO
sudo bash scripts/remaster.sh ~/dex-build  # Assemble DEX ISO
</code></pre>
  <p class="outputs">
    <strong>Outputs:</strong>
    <code>~/dex-build/dex-os-0.2-amd64.iso</code> (bootable UEFI ISO) •
    <code>~/dex-build/dex-os-0.2-amd64.iso.sha256</code> (checksum) •
    <code>~/dex-build/dex-os-0.2-amd64.packages.tsv</code> (full package inventory)
  </p>
</div>

<div class="section">
  <h2>Current Development Status</h2>
  <div class="status-grid">
    <div class="status-card warning">
      <h3>⚠️ Not a 1.0 Release</h3>
      <p>This is a development build (<code>0.2</code>) for validation.</p>
    </div>
    <div class="status-card info">
      <h3>Known Gaps</h3>
      <ul>
        <li>Installer, boot splash, and some desktop shortcuts show upstream branding</li>
        <li>First-party app suite incomplete (only Monitor works end-to-end)</li>
        <li>No Secure Boot, OEM driver, upgrade, or physical hardware qualification</li>
        <li>Single VM install path tested (auto-partition, English, no encryption)</li>
      </ul>
    </div>
    <div class="status-card link">
      <h3>Track Progress</h3>
      <ul>
        <li><a href="DEVELOPMENT_STATUS.html">Milestone tracker</a></li>
        <li><a href="KNOWN_ISSUES.html">Open issues</a></li>
        <li><a href="TEST_RESULTS.html">Verification log</a></li>
        <li><a href="ROADMAP.html">Release gates</a></li>
      </ul>
    </div>
  </div>
</div>

<div class="section">
  <h2>License</h2>
  <div class="license-grid">
    <div class="license-card">
      <h3>Code</h3>
      <p><strong>GPL-3.0-or-later</strong> — matching Plasma/Ubuntu base</p>
    </div>
    <div class="license-card">
      <h3>Artwork</h3>
      <p><strong>CC-BY-SA-4.0</strong> — original DEX Design System</p>
    </div>
    <div class="license-card">
      <h3>Base OS</h3>
      <p>Ubuntu licensing applies — see <code>/usr/share/doc/*/copyright</code> in live image</p>
    </div>
  </div>
</div>

<div class="section">
  <h2>Credits</h2>
  <p class="lead">
    <strong>Studio:</strong> DS_DEX_DEV Studios &nbsp;|&nbsp;
    <strong>Creator:</strong> Dandusnehith &nbsp;|&nbsp;
    <strong>Upstream:</strong> Ubuntu, KDE Plasma, Qt, Calamares, GRUB, systemd, and the entire FOSS ecosystem
  </p>
</div>

<footer>
  <p><a href="https://github.com/Dandusnehith/dex-os">GitHub Repository</a> · 
     <a href="https://github.com/Dandusnehith/dex-os/releases">Releases</a> · 
     <a href="https://github.com/Dandusnehith/dex-os/actions">CI/CD</a> · 
     <a href="https://github.com/Dandusnehith/dex-os/issues">Issues</a></p>
  <p>DEX OS — Premium minimalist Linux desktop OS</p>
</footer>

<style>
/* DEX Design System CSS Variables */
:root {
  --dex-graphite: #172332;
  --dex-midnight: #101720;
  --dex-silver: #dae4f0;
  --dex-accent: #85baff;
  --dex-accent-dark: #5a9ce8;
  --dex-border: #2a3a4f;
  --dex-card: #1e2a3a;
  --dex-card-hover: #243447;
  --dex-text: #e8eef7;
  --dex-text-muted: #9ab0c8;
  --dex-success: #4ec990;
  --dex-warning: #f5c542;
  --dex-wip: #f5a623;
}

/* Base overrides for minima theme */
body { 
  background: var(--dex-midnight); 
  color: var(--dex-text);
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "DejaVu Sans", sans-serif;
}
main { max-width: 960px; margin: 0 auto; padding: 2rem 1.5rem; }
h1, h2, h3, h4 { color: var(--dex-silver); font-weight: 600; line-height: 1.3; }
h1 { font-size: 2.5rem; letter-spacing: -0.02em; }
h2 { font-size: 1.75rem; border-bottom: 1px solid var(--dex-border); padding-bottom: 0.5rem; margin-top: 3rem; }
h3 { font-size: 1.25rem; }
h4 { font-size: 1rem; }
a { color: var(--dex-accent); text-decoration: none; transition: color 0.15s ease; }
a:hover { color: var(--dex-accent-dark); text-decoration: underline; }
code { background: rgba(133, 186, 255, 0.1); color: var(--dex-accent); padding: 0.15em 0.4em; border-radius: 4px; font-size: 0.9em; font-family: "JetBrains Mono", "Fira Code", "DejaVu Sans Mono", monospace; }
pre { background: var(--dex-graphite); border: 1px solid var(--dex-border); border-radius: 8px; padding: 1.25rem; overflow-x: auto; }
pre code { background: none; color: inherit; padding: 0; font-size: 0.875rem; line-height: 1.6; }
blockquote { border-left: 3px solid var(--dex-accent); background: rgba(133, 186, 255, 0.05); padding: 1rem 1.5rem; border-radius: 0 8px 8px 0; margin: 1.5rem 0; color: var(--dex-text-muted); }

/* Hero */
.hero { text-align: center; padding: 3rem 0 2rem; background: linear-gradient(180deg, var(--dex-graphite) 0%, var(--dex-midnight) 100%); margin: -2rem -1.5rem 2rem; border-bottom: 1px solid var(--dex-border); }
.hero .logo { margin-bottom: 1rem; filter: drop-shadow(0 4px 12px rgba(133, 186, 255, 0.3)); }
.hero h1 { font-size: 3rem; margin: 0.5rem 0; background: linear-gradient(90deg, var(--dex-silver), var(--dex-accent)); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; }
.tagline { font-size: 1.25rem; color: var(--dex-text-muted); margin: 0.5rem 0 1.5rem; font-weight: 400; }
.subtitle { font-size: 1rem; color: var(--dex-text-muted); margin: 0 0 2rem; max-width: 600px; margin-left: auto; margin-right: auto; }
.hero-links { display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap; margin-bottom: 2rem; }
.badges { display: flex; gap: 0.5rem; justify-content: center; flex-wrap: wrap; }

/* Buttons */
.btn { display: inline-flex; align-items: center; gap: 0.5rem; padding: 0.75rem 1.5rem; border-radius: 6px; font-weight: 600; font-size: 0.9rem; transition: all 0.15s ease; border: none; cursor: pointer; text-decoration: none; }
.btn-primary { background: var(--dex-accent); color: var(--dex-graphite); }
.btn-primary:hover { background: var(--dex-accent-dark); color: var(--dex-graphite); text-decoration: none; transform: translateY(-1px); box-shadow: 0 4px 12px rgba(133, 186, 255, 0.3); }
.btn-secondary { background: var(--dex-card); color: var(--dex-silver); border: 1px solid var(--dex-border); }
.btn-secondary:hover { background: var(--dex-card-hover); border-color: var(--dex-accent); text-decoration: none; }

/* Sections */
.section { margin: 3rem 0; }
.lead { font-size: 1.1rem; color: var(--dex-text-muted); margin-bottom: 1.5rem; line-height: 1.7; }

/* Spec Grid */
.spec-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 1rem; }
.spec-card { background: var(--dex-card); border: 1px solid var(--dex-border); border-radius: 8px; padding: 1.5rem; transition: all 0.2s ease; }
.spec-card:hover { border-color: var(--dex-accent); transform: translateY(-2px); box-shadow: 0 8px 24px rgba(0,0,0,0.3); }
.spec-card h3 { font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.08em; color: var(--dex-accent); margin: 0 0 0.5rem; }
.spec-card p { margin: 0; color: var(--dex-silver); font-weight: 500; }

/* Design Grid */
.design-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 1.5rem; }
.design-card { background: var(--dex-card); border: 1px solid var(--dex-border); border-radius: 12px; padding: 2rem; transition: all 0.2s ease; }
.design-card:hover { border-color: var(--dex-accent); }
.design-icon { font-size: 2.5rem; margin-bottom: 1rem; display: block; }
.design-card h3 { margin: 0 0 0.75rem; font-size: 1.1rem; }
.design-card p { margin: 0; color: var(--dex-text-muted); font-size: 0.95rem; line-height: 1.6; }
.design-card code { font-size: 0.85rem; }

/* Apps Grid */
.apps-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.5rem; }
.app-card { background: var(--dex-card); border: 1px solid var(--dex-border); border-radius: 12px; padding: 1.5rem; transition: all 0.2s ease; display: flex; flex-direction: column; }
.app-card:hover { border-color: var(--dex-accent); }
.app-card h4 { margin: 0 0 0.5rem; font-size: 1.1rem; }
.app-card p { margin: 0 0 1rem; color: var(--dex-text-muted); font-size: 0.95rem; line-height: 1.6; flex: 1; }
.badge { display: inline-block; padding: 0.25rem 0.75rem; border-radius: 999px; font-size: 0.7rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.05em; width: fit-content; }
.badge.done { background: rgba(78, 201, 144, 0.15); color: var(--dex-success); border: 1px solid rgba(78, 201, 144, 0.3); }
.badge.wip { background: rgba(245, 166, 35, 0.15); color: var(--dex-wip); border: 1px solid rgba(245, 166, 35, 0.3); }

/* Checklist */
.checklist { list-style: none; padding: 0; display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 0.75rem; }
.checklist li { background: var(--dex-card); border: 1px solid var(--dex-border); border-radius: 8px; padding: 1rem 1.25rem; display: flex; align-items: flex-start; gap: 0.75rem; transition: border-color 0.2s; }
.checklist li:hover { border-color: var(--dex-accent); }
.checklist li::before { content: "✓"; color: var(--dex-success); font-weight: 700; font-size: 1.25rem; flex-shrink: 0; margin-top: -0.125rem; }

/* Steps */
.steps { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 2rem; }
.step { display: flex; gap: 1rem; }
.step-number { width: 40px; height: 40px; border-radius: 50%; background: var(--dex-accent); color: var(--dex-graphite); display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 1.25rem; flex-shrink: 0; box-shadow: 0 4px 12px rgba(133, 186, 255, 0.3); }
.step-content h3 { margin: 0 0 0.5rem; font-size: 1.1rem; }
.step-content p { margin: 0; color: var(--dex-text-muted); font-size: 0.95rem; }
.step-content ul { margin: 0.5rem 0 0; padding-left: 1.25rem; color: var(--dex-text-muted); }
.step-content li { margin: 0.25rem 0; }
.step-links { display: flex; gap: 1rem; justify-content: center; margin-top: 2rem; flex-wrap: wrap; }

/* Status Grid */
.status-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.5rem; }
.status-card { background: var(--dex-card); border: 1px solid var(--dex-border); border-radius: 12px; padding: 1.5rem; }
.status-card.warning { border-left: 4px solid var(--dex-warning); }
.status-card.info { border-left: 4px solid var(--dex-accent); }
.status-card.link { border-left: 4px solid var(--dex-success); }
.status-card h3 { margin: 0 0 1rem; font-size: 1.1rem; }
.status-card ul { margin: 0; padding-left: 1.25rem; color: var(--dex-text-muted); }
.status-card li { margin: 0.5rem 0; }
.status-card a { font-weight: 500; }

/* License Grid */
.license-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.5rem; }
.license-card { background: var(--dex-card); border: 1px solid var(--dex-border); border-radius: 12px; padding: 2rem; text-align: center; }
.license-card h3 { margin: 0 0 0.5rem; color: var(--dex-accent); }
.license-card p { margin: 0; color: var(--dex-text-muted); }

/* Footer */
footer { margin-top: 4rem; padding-top: 2rem; border-top: 1px solid var(--dex-border); text-align: center; color: var(--dex-text-muted); font-size: 0.9rem; }
footer a { color: var(--dex-text-muted); }
footer a:hover { color: var(--dex-accent); }

/* Badges */
img[alt="Release"], img[alt="GitHub Pages"], img[alt="License"], img[alt="Build"] { 
  border-radius: 4px; 
  box-shadow: 0 2px 8px rgba(0,0,0,0.3);
}

/* Responsive */
@media (max-width: 640px) {
  .hero h1 { font-size: 2rem; }
  .tagline { font-size: 1rem; }
  .btn { width: 100%; justify-content: center; }
  .hero-links { flex-direction: column; }
  .step { flex-direction: column; align-items: center; text-align: center; }
  .step-number { margin-bottom: 0.5rem; }
}
</style>