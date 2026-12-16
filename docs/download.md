---
layout: default
title: Get DEX OS
permalink: /download/
---
<section class="section container">
  <h1>Get DEX OS 0.2</h1>
  <p>DEX OS is a development image for x86-64 UEFI virtual machines. Use a fresh 40 GiB virtual disk, 4 CPU cores and at least 4 GiB of RAM.</p>
  <p><a class="btn btn--primary" href="https://github.com/Dandusnehith/dex-os/releases">Check release availability</a>
  <a class="btn btn--secondary" href="{{ '/build/' | relative_url }}">Build from source</a></p>
  <h2>Verify the image</h2>
  <p>Graphite test image: 5,230,952,448 bytes. SHA-256:</p>
  <pre><code>5ca7f580a278dd9d01ec636cfd8c144d18bf130abb4873d49ae9c7fa83bcf008</code></pre>
  <p>For split releases, download every numbered part and the SHA-256 file from the same release. In a fresh directory, join the parts in order and check the result:</p>
  <pre><code>cat dex-os-0.2-amd64.iso.part* &gt; dex-os-0.2-amd64.iso
sha256sum -c dex-os-0.2-amd64.iso.sha256</code></pre>
  <p>On Windows, run these commands in Command Prompt:</p>
  <pre><code>copy /b dex-os-0.2-amd64.iso.part00+dex-os-0.2-amd64.iso.part01+dex-os-0.2-amd64.iso.part02 dex-os-0.2-amd64.iso
certutil -hashfile dex-os-0.2-amd64.iso SHA256</code></pre>
  <p>Compare the output with the release checksum before booting. Local builds have their own checksums.</p>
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
