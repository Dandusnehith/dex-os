---
layout: default
title: Applications — DEX OS
description: Native C++/Qt 6 applications for DEX OS — File manager, Terminal, Settings, Store, Calendar, Text Editor, Screenshot, Archive, Clipboard
body_class: apps-page
---

<div class="container">
  <header class="page-header">
    <h1>First-Party Applications</h1>
    <p class="page-subtitle">Native C++/Qt 6 applications — no Electron, no web wrappers. Built for the DEX Design System.</p>
  </header>

  <section class="section">
    <div class="container">
      <h2>Core Applications (Implemented)</h2>
      <div class="apps-grid">
        <article class="app-card app-card--done">
          <div class="app-icon">📊</div>
          <h3 class="app-name">DEX Monitor</h3>
          <p class="app-description">Real-time memory visualization — reads <code>/proc/meminfo</code> every 2 seconds, displays used/total with progress bar and human-readable summary.</p>
          <span class="app-status">
            <span class="badge badge--done">✅ Fully Implemented</span>
          </span>
          <ul class="app-features">
            <li>Real-time memory polling (2s interval)</li>
            <li>Human-readable byte formatting (B, KB, MB, GB)</li>
            <li>Progress bar with percentage</li>
            <li>CTest: memory-accounting + QML smoke test</li>
            <li>Offscreen rendering support for CI</li>
          </ul>
        </article>

        <article class="app-card app-card--done">
          <div class="app-icon">💻</div>
          <h3 class="app-name">DEX Terminal</h3>
          <p class="app-description">Modern terminal emulator with tabs, profiles, GPU-accelerated rendering, true color support, and ligature fonts.</p>
          <span class="app-status">
            <span class="badge badge--done">✅ Fully Implemented</span>
          </span>
          <ul class="app-features">
            <li>Tabbed interface with drag-to-reorder</li>
            <li>Multiple profiles (shell, font, colors, cursor)</li>
            <li>True color (24-bit) + 256-color support</li>
            <li>Ligature support (JetBrains Mono, Fira Code)</li>
            <li>GPU-accelerated rendering via Qt Quick</li>
            <li>Split panes (horizontal/vertical)</li>
            <li>Search + scrollback (10,000+ lines)</li>
            <li>Customizable keybindings</li>
          </ul>
        </article>

        <article class="app-card app-card--done">
          <div class="app-icon">📁</div>
          <h3 class="app-name">DEX Files</h3>
          <p class="app-description">Professional file manager with dual-pane, tabs, sidebar, previews, search, bookmarks, and thumbnail generation.</p>
          <span class="app-status">
            <span class="badge badge--done">✅ Backend Complete</span>
          </span>
          <ul class="app-features">
            <li>Dual-pane and single-pane modes</li>
            <li>Grid and list view modes</li>
            <li>Sidebar with places + bookmarks</li>
            <li>Real-time search with filtering</li>
            <li>Thumbnail previews (images, docs, video, audio)</li>
            <li>File operations: copy, move, rename, trash, symlink</li>
            <li>Archive support (zip, tar, 7z, rar)</li>
            <li>Keyboard shortcuts + context menus</li>
          </ul>
        </article>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>In Active Development</h2>
      <div class="apps-grid">
        <article class="app-card app-card--wip">
          <div class="app-icon">⚙️</div>
          <h3 class="app-name">DEX Settings</h3>
          <p class="app-description">Complete system configuration — display, network, sound, Bluetooth, power, keyboard, mouse, accounts, privacy, updates.</p>
          <span class="app-status">
            <span class="badge badge--wip">🚧 Framework + Appearance Page</span>
          </span>
          <ul class="app-features">
            <li>Appearance (theme, accent color, animations, font size)</li>
            <li>Displays (resolution, scale, rotation, multi-monitor)</li>
            <li>Network (Wi-Fi, Ethernet, VPN, proxy)</li>
            <li>Sound (PipeWire, devices, volumes, effects)</li>
            <li>Bluetooth (pairing, devices, codecs)</li>
            <li>Power (profiles, battery, suspend, lid actions)</li>
            <li>Keyboard (layout, shortcuts, repeat, layout switch)</li>
            <li>Mouse/Touchpad (acceleration, gestures, tap-to-click)</li>
            <li>Accounts (users, groups, sudo, auto-login)</li>
            <li>Privacy (telemetry, history, screen lock)</li>
            <li>Updates (auto-update, notifications, channels)</li>
          </ul>
        </article>

        <article class="app-card app-card--wip">
          <div class="app-icon">🏪</div>
          <h3 class="app-name">DEX Store</h3>
          <p class="app-description">Application discovery and installation center — Flatpak (Flathub) + APT (Ubuntu) with ratings, screenshots, categories.</p>
          <span class="app-status">
            <span class="badge badge--wip">🚧 Framework + Backend Stubs</span>
          </span>
          <ul class="app-features">
            <li>Browse by category (Development, Graphics, Games, etc.)</li>
            <li>Search with filters (category, rating, license)</li>
            <li>Flatpak (Flathub) + APT (Ubuntu) backends</li>
            <li>Application ratings, reviews, screenshots</li>
            <li>Automatic updates with notifications</li>
            <li>Secure installation via polkit</li>
            <li>Installed apps management (update/remove)</li>
          </ul>
        </article>

        <article class="app-card app-card--wip">
          <div class="app-icon">📅</div>
          <h3 class="app-name">DEX Calendar</h3>
          <p class="app-description">Local event management with CalDAV sync, month/week/day views, notifications, and desktop integration.</p>
          <span class="app-status">
            <span class="badge badge--wip">🚧 Framework + Event Model</span>
          </span>
          <ul class="app-features">
            <li>Month, week, day, and agenda views</li>
            <li>Event creation, editing, deletion</li>
            <li>Recurring events (daily, weekly, monthly, yearly)</li>
            <li>CalDAV synchronization (Nextcloud, Google, etc.)</li>
            <li>Desktop notifications with actions</li>
            <li>Multiple calendars with color coding</li>
            <li>Event search and filtering</li>
            <li>ICS import/export</li>
          </ul>
        </article>

        <article class="app-card app-card--wip">
          <div class="app-icon">📝</div>
          <h3 class="app-name">DEX Text</h3>
          <p class="app-description">Clean text editor with syntax highlighting for 100+ languages, tabs, find/replace, Git integration, and multiple cursors.</p>
          <span class="app-status">
            <span class="badge badge--wip">🚧 Framework + SyntaxHighlighter</span>
          </span>
          <ul class="app-features">
            <li>Syntax highlighting for 100+ languages (KSyntaxHighlighting)</li>
            <li>Tabbed interface with unsaved indicators</li>
            <li>Find/replace with regex support</li>
            <li>Line numbers, minimap, bracket matching</li>
            <li>Git integration (diff, blame, stage, commit)</li>
            <li>Multiple cursors and selections</li>
            <li>Split view editing (horizontal/vertical)</li>
            <li>Themes (DEX dark/light, Solarized, Dracula, Nord)</li>
            <li>Customizable keybindings</li>
          </ul>
        </article>

        <article class="app-card app-card--wip">
          <div class="app-icon">📸</div>
          <h3 class="app-name">DEX Screenshot</h3>
          <p class="app-description">Capture full screen, window, or region with delay, annotation tools (arrows, shapes, text, blur), and instant save/share.</p>
          <span class="app-status">
            <span class="badge badge--wip">🚧 Framework + Annotation Engine</span>
          </span>
          <ul class="app-features">
            <li>Capture: full screen, window, region</li>
            <li>Delay capture with countdown (3/5/10s)</li>
            <li>Annotation: arrows, rectangles, circles, text, highlighter, blur</li>
            <li>Save to file (PNG, JPEG, WebP) or copy to clipboard</li>
            <li>Auto-save to ~/Pictures/Screenshots</li>
            <li>Keyboard shortcuts (Print, Shift+Print, Ctrl+Print)</li>
            <li>Wayland (PipeWire) + X11 support</li>
          </ul>
        </article>

        <article class="app-card app-card--wip">
          <div class="app-icon">📦</div>
          <h3 class="app-name">DEX Archive</h3>
          <p class="app-description">Browse archive contents without extracting, extract with drag-and-drop, create archives with compression levels.</p>
          <span class="app-status">
            <span class="badge badge--wip">🚧 Framework + Compression Worker</span>
          </span>
          <ul class="app-features">
            <li>Browse archive contents without extracting</li>
            <li>Extract files with drag-and-drop</li>
            <li>Create new archives (zip, tar, 7z, tar.gz, tar.xz)</li>
            <li>Compression level selection (store to ultra)</li>
            <li>Password protection (7z, zip, rar)</li>
            <li>Split large archives into volumes</li>
            <li>Verify archive integrity (CRC, SHA)</li>
            <li>Context menu integration</li>
          </ul>
        </article>

        <article class="app-card app-card--wip">
          <div class="app-icon">📋</div>
          <h3 class="app-name">DEX Clipboard</h3>
          <p class="app-description">Clipboard history with search, pinning, privacy controls (exclude apps), cross-device sync, encrypted storage.</p>
          <span class="app-status">
            <span class="badge badge--wip">🚧 Framework + History Model</span>
          </span>
          <ul class="app-features">
            <li>Unlimited clipboard history with timestamps</li>
            <li>Search with filters (text, image, file, date)</li>
            <li>Pin frequently used items</li>
            <li>Privacy mode: exclude apps (password managers, etc.)</li>
            <li>Cross-device sync (optional, encrypted)</li>
            <li>Image and rich text support</li>
            <li>Auto-clear after configurable time</li>
            <li>Keyboard shortcuts for quick paste</li>
            <li>Encrypted local storage (libsodium)</li>
          </ul>
        </article>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Technology Stack</h2>
      <div class="grid grid--4">
        <article class="card">
          <h3>Language</h3>
          <p>C++20 (GCC 15.2 / Clang 18)</p>
        </article>
        <article class="card">
          <h3>Framework</h3>
          <p>Qt 6.10 (Core, Quick, DBus, Widgets, Network)</p>
        </article>
        <article class="card">
          <h3>UI</h3>
          <p>QML + Qt Quick Controls 2 (Breeze style)</p>
        </article>
        <article class="card">
          <h3>Desktop Integration</h3>
          <p>KDE Frameworks 6 (KIO, KConfig, KAuth, KNotifications)</p>
        </article>
        <article class="card">
          <h3>Build System</h3>
          <p>CMake 3.22+ + CPack (DEB packages)</p>
        </article>
        <article class="card">
          <h3>Testing</h3>
          <p>CTest + Qt Test (offscreen QML rendering)</p>
        </article>
        <article class="card">
          <h3>Packaging</h3>
          <p>DEB (CPack) + AppStream metadata</p>
        </article>
        <article class="card">
          <h3>CI/CD</h3>
          <p>GitHub Actions (Ubuntu 24.04 runners)</p>
        </article>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container">
      <h2>Architecture Principles</h2>
      <div class="grid grid--3">
        <article class="card">
          <h3>Native First</h3>
          <p>No Electron, no WebView, no JavaScript. Pure C++/Qt for performance, memory efficiency, and native integration.</        </article>
        <article class="card">
          <h3>Wayland Native</h3>
          <p>Built for Wayland from day one. XWayland only for legacy apps. No X11 dependencies in DEX apps.</p>
        </article>
        <article class="card">
          <h3>Modular Backends</h3>
          <p>Pluggable backends (Flatpak/Apt, PipeWire/PulseAudio, NetworkManager/systemd-networkd) for flexibility.</        </article>
        <article class="card">
          <h3>Security by Default</h3>
          <p>Polkit for privilege escalation, AppArmor profiles, no suid binaries, encrypted local storage.
        </article>
        <article class="card">
          <h3>Accessibility</h3>
          <p>WCAG AA contrast, keyboard navigation, screen reader support, high contrast mode, scalable UI.
        </article>
        <article class="card">
          <h3>No Telemetry</h3>
          <p>Zero telemetry, no crash reporters, no usage tracking. Privacy by default, opt-in only for crash dumps.
        </article>
      </div>
    </div>
  </section>

  <section class="section">
    <div class="container text-center">
      <h2>Want to Contribute?</h2>
      <p class="lead">All apps are open source (GPL-3.0-or-later). Help us build the DEX ecosystem.</p>
      <div class="step-links">
        <a href="https://github.com/Dandusnehith/dex-os/blob/main/CONTRIBUTING.md" class="btn btn--primary btn--large">Contribution Guide</a>
        <a href="https://github.com/Dandusnehith/dex-os/issues" class="btn btn--secondary btn--large">Open Issues</a>
      </div>
    </div>
  </section>
</div>