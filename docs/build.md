---
title: Build Coast
permalink: /build/
description: Build the ten Qt applications, assemble the Coast installer and boot the verified image in QEMU.
---
<section class="wrap band guide">
  <div class="label">Developer guide</div>
  <h1>Build Coast.</h1>
  <p class="lead">Coast is the current source build. To skip compilation, download the <a href="{{ '/download/' | relative_url }}">Graphite R2 preview</a>.</p>
  <h2>01 &nbsp; Prepare the builder</h2>
  <p>Use Ubuntu 26.04 amd64 with Git and at least 50 GiB free on a Linux filesystem. Install the <a href="{{ site.repo_url }}/blob/main/BUILD_INSTRUCTIONS.md">build dependencies</a>, then clone the repository.</p>
  <pre><code>git clone https://github.com/Dandusnehith/dex-os.git
cd dex-os</code></pre>
  <h2>02 &nbsp; Compile and assemble</h2>
  <p>Run these commands in order. The first builds and tests the apps. The next two verify the signed base media and assemble a bootable image.</p>
  <pre><code>bash scripts/build-desktop.sh
bash scripts/fetch-media.sh
bash scripts/remaster.sh "$HOME/dex-build"</code></pre>
  <p>The builder writes the ISO, checksum, package list and packages to <code>~/dex-build/next/</code>. It refuses to overwrite an existing ISO.</p>
  <h2>03 &nbsp; Verify and boot</h2>
  <pre><code>iso="$HOME/dex-build/next/dex-os-0.2-amd64.iso"
bash scripts/verify-iso.sh "$iso" &amp;&amp; bash scripts/live-vm.sh "$iso"</code></pre>
  <p>This opens a diskless QEMU VM. Select <strong>Try DEX OS</strong> to explore the live desktop. For a full installation, follow the <a href="{{ site.repo_url }}/blob/main/BUILD_INSTRUCTIONS.md">blank virtual disk instructions</a>.</p>
  <img class="capture" src="{{ '/assets/images/boot.png' | relative_url }}" alt="Coast GRUB menu with separate Install and Try options" width="1280" height="800" loading="lazy">
</section>
