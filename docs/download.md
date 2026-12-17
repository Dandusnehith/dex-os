---
title: Download Graphite R2
permalink: /download/
description: Download the three parts of DEX OS Graphite R2, join them on Windows or Linux and verify the bootable ISO.
---
{% assign release = site.repo_url | append: '/releases/download/graphite-0.2-r2/dex-os-0.2-amd64.iso' %}
<section class="wrap band guide">
  <div class="label">Download &nbsp; / &nbsp; 0.2 preview</div>
  <h1>Graphite R2</h1>
  <p class="lead">The public DEX OS image for Intel and AMD x86-64 virtual machines. Looking for the newer desktop? <a href="{{ '/build/' | relative_url }}">Build Coast from source.</a></p>
  <h2>01 &nbsp; Download all three parts</h2>
  <p>Save the parts and checksum together in a new folder. Allow 11 GB of space for the downloads and the assembled 5.23 GB ISO.</p>
  <div class="downloads">
    {% for n in (0..2) %}
    <a href="{{ release }}.part0{{ n }}">Part 0{{ n }} <span>{% if n == 2 %}1.46{% else %}1.89{% endif %} GB &nbsp; ↓</span></a>
    {% endfor %}
    <a href="{{ release }}.sha256">Checksum <span>SHA-256 &nbsp; ↓</span></a>
  </div>
  <a class="more" href="{{ site.repo_url }}/releases/tag/graphite-0.2-r2">Release notes and package inventory ↗</a>
  <h2>02 &nbsp; Join and verify</h2>
  <p>Open the download folder in your terminal. Choose your operating system for the commands.</p>
  <div class="platform" hidden>
    <button aria-pressed="true" data-platform="windows">Windows</button>
    <button aria-pressed="false" data-platform="linux">Linux</button>
  </div>
  <div id="windows">
    <h3>Command Prompt (cmd.exe)</h3>
    <pre><code>copy /b dex-os-0.2-amd64.iso.part00+dex-os-0.2-amd64.iso.part01+dex-os-0.2-amd64.iso.part02 dex-os-0.2-amd64.iso
certutil -hashfile dex-os-0.2-amd64.iso SHA256</code></pre>
    <p>Compare the result with the SHA-256 below. Uppercase and lowercase letters are equivalent.</p>
  </div>
  <div id="linux">
    <h3>Linux terminal</h3>
    <pre><code>cat dex-os-0.2-amd64.iso.part0[012] &gt; dex-os-0.2-amd64.iso
sha256sum -c dex-os-0.2-amd64.iso.sha256</code></pre>
    <p>Look for <strong>OK</strong> before booting.</p>
  </div>
  <h3>Expected SHA-256</h3>
  <pre><code>db6029099b03885b3dd03b8b12f115a105f0baf7f68cca648f9765243da5bd6c</code></pre>
  <p>If the result differs, check that all three parts came from this release and downloaded completely. Do not boot a mismatched image.</p>
  <h2>03 &nbsp; Boot the ISO</h2>
  <p>Create a 64-bit Linux VM with UEFI, Secure Boot off, 4 vCPUs, 4 GiB RAM and a blank 40 GiB disk. Attach the assembled ISO as a virtual DVD.</p>
  <img class="capture" src="{{ '/assets/images/r2-grub.png' | relative_url }}" width="1280" height="800" loading="lazy" alt="Graphite R2 boot menu with Try or Install DEX OS selected">
  <p>Select <strong>Try or Install DEX OS</strong>. Explore the live session, or open <strong>Install DEX OS</strong> on the desktop. Only select Erase disk on the blank virtual disk. Remove the ISO before rebooting.</p>
  <a class="more" href="{{ site.repo_url }}/blob/main/VMWARE_INSTALL.md">VMware guide ↗</a>
</section>
