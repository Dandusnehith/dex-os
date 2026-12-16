---
layout: default
title: Build DEX OS
permalink: /build/
---
<section class="section container">
  <h1>Build DEX OS</h1>
  <p>Use Ubuntu 26.04 amd64 with at least 50 GiB free on a Linux filesystem.</p>
  <p>Install the dependencies listed in the <a href="https://github.com/Dandusnehith/dex-os/blob/main/BUILD_INSTRUCTIONS.md">build guide</a>. From the repository root, run:</p>
  <pre><code>bash scripts/build-desktop.sh
bash scripts/fetch-media.sh
bash scripts/remaster.sh "$HOME/dex-build"
bash scripts/live-vm.sh "$HOME/dex-build/next/dex-os-0.2-amd64.iso"</code></pre>
  <p>The last command opens a diskless UEFI test VM. Package logs are in each project's build directory under <code>~/dex-build/next</code>.</p>
</section>
