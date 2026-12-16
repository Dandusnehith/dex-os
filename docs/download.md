---
layout: default
title: Get DEX OS
permalink: /download/
---
<section class="section container">
  <h1>Get DEX OS 0.2 Graphite R2</h1>
  <p>DEX OS is a development image for x86-64 UEFI virtual machines. Use a fresh 40 GiB virtual disk, 4 CPU cores and at least 4 GiB of RAM.</p>
  <p><a class="btn btn--primary" href="https://github.com/Dandusnehith/dex-os/releases/tag/graphite-0.2-r2">Download Graphite R2 parts</a>
  <a class="btn btn--secondary" href="{{ '/build/' | relative_url }}">Build from source</a></p>
  <h2>Verify the image</h2>
  <p>Graphite R2: 5,230,952,448 bytes. SHA-256:</p>
  <pre><code>db6029099b03885b3dd03b8b12f115a105f0baf7f68cca648f9765243da5bd6c</code></pre>
  <p>Download <strong>part00, part01, part02</strong> and the <strong>.sha256</strong> file from the same release. Allow 11 GB of free space for the parts and the assembled ISO. The package inventory and source code are optional.</p>
  <p>On Linux, open a terminal in the download directory:</p>
  <pre><code>cat dex-os-0.2-amd64.iso.part0[012] &gt; dex-os-0.2-amd64.iso
sha256sum -c dex-os-0.2-amd64.iso.sha256</code></pre>
  <p>On Windows, run these commands in Command Prompt:</p>
  <pre><code>copy /b dex-os-0.2-amd64.iso.part00+dex-os-0.2-amd64.iso.part01+dex-os-0.2-amd64.iso.part02 dex-os-0.2-amd64.iso
certutil -hashfile dex-os-0.2-amd64.iso SHA256</code></pre>
  <p>On Windows, compare the result with the SHA-256 above. On Linux, look for <strong>OK</strong>. Attach only the assembled ISO to your VM. Local builds have their own checksums.</p>
  <h2>Start the VM</h2>
  <p>Attach the ISO, boot with UEFI and Secure Boot off, then choose <strong>Try or Install DEX OS</strong>. Use the installer on the desktop to install to the blank virtual disk. Disconnect the ISO before starting the installed system.</p>
  <a href="https://github.com/Dandusnehith/dex-os/blob/main/VMWARE_INSTALL.md">VMware instructions</a> ·
  <a href="https://github.com/Dandusnehith/dex-os/blob/main/TEST_RESULTS.md">Test results</a>
  <h2>Installation preview</h2>
  <div class="grid grid--2">
    <figure><img src="{{ '/assets/images/graphite-installer.png' | relative_url }}" alt="DEX installer welcome page"><figcaption>Live installer</figcaption></figure>
    <figure><img src="{{ '/assets/images/graphite-login.png' | relative_url }}" alt="Password sign-in over the Strata wallpaper"><figcaption>Installed system sign-in</figcaption></figure>
  </div>
</section>
