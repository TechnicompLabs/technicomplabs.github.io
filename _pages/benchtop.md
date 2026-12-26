---
title: Technicomp Benchtop Linux
permalink: /benchtop/
section: Software
kicker: Workstation distribution · x86-64 alpha
subtitle: I use the Benchtop Linux alpha on my own computers to examine firmware, build software and run virtual machines. It is an immutable GNOME workstation distribution based on openSUSE Tumbleweed.
image: /assets/images/tc-benchtop-board.png
contents:
  - label: Workstation design
    anchor: the-workstation
  - label: Applications and updates
    anchor: applications-and-updates
  - label: Installation
    anchor: trying-the-alpha
  - label: Source and builds
    anchor: project-resources
---
{% assign repo = site.data.notebooks.benchtop.url %}
<figure class="artwork">
  <a href="{{ '/assets/images/tc-benchtop-board.png' | relative_url }}"><img src="{{ '/assets/images/tc-benchtop-board.png' | relative_url }}" width="3840" height="2400" alt="Technicomp Labs emblem on the navy Benchtop desktop background"></a>
  <figcaption>Default GNOME background and the <a href="{{ '/assets/images/tc-benchtop-l.png' | relative_url }}">light</a> and <a href="{{ '/assets/images/tc-benchtop-d.png' | relative_url }}">dark</a> alternatives. <a href="https://github.com/TechnicompLabs/benchtop-branding">Technicomp Labs</a>, <a href="{{ '/assets/images/COPYING.artwork.txt' | relative_url }}">CC BY-SA 4.0</a>.</figcaption>
</figure>

## The workstation

I started Benchtop while [studying the delivery of security updates]({{ '/research/#technicomp-benchtop-linux-tcbl' | relative_url }}). I wanted to keep my development tools current, but I also wanted to decide when to change the kernel or install a new version of GNOME. A driver update in the middle of a series of measurements can affect the comparison.

I derived the initial package selection from openSUSE Aeon and use the tested openSUSE Tumbleweed snapshot to build the installation medium and packages. The alpha uses Tumbleweed’s kernel and GNOME. I plan to maintain an upstream long-term support kernel and the preceding GNOME release for as long as upstream supports it. I also want to offer a current kernel for newer hardware.

[Distribution design]({{ repo }}/blob/main/System%20Design/System%20Core/Distro%20Vision.md) · [Desktop and input]({{ repo }}/blob/main/System%20Design/UX%20and%20Desktop/README.md)

## Applications and updates

The root filesystem is read-only. I use `transactional-update` to apply changes to a new Btrfs snapshot. On the next boot I can use the updated system or return to a previous snapshot.

I install desktop applications from Flathub with GNOME Software. The first time I run `brew`, Benchtop sets up Homebrew in my account. This allows me to install additional command line tools without creating a new system snapshot. I am also considering an AppImage backend for GNOME Software.

## Trying the alpha

[Download an x86-64 installer from the openSUSE Build Service](https://download.opensuse.org/repositories/home:/technicomp:/benchtop:/installer/images/iso/)

The ISO boots the Agama network installer. Agama downloads the selected packages from the Tumbleweed and Benchtop repositories during installation. Consequently, two installations from the same ISO can contain different package versions. The installer offers optional disk encryption and TPM enrollment.

| Component | Minimum | Recommended |
| --- | --- | --- |
| x86-64-v3 processor | 4 cores | 8 cores |
| Memory | 16 GB | 32 GB or more |
| SSD | 256 GB | 1 TB |

I use a display of at least 1920 × 1080 and hardware acceleration for GNOME on Wayland as my test baseline. Smaller systems may run the distribution.

In December I [installed two successive builds]({{ '/blog/2026/12/benchtop-installation/' | relative_url }}) in a UEFI virtual machine with Secure Boot and a TPM. I retired the earlier self-installing image and its tik installer on December 5.

## Project resources

{% if site.benchtop_site.live %}
[Benchtop Linux website]({{ site.benchtop_site.url }})
{% endif %}
[Development notebook]({{ repo }}) · [Build configuration]({{ repo }}/blob/main/System%20Design/Build%20and%20Packaging/README.md) · [Installer source](https://github.com/TechnicompLabs/benchtop-installer) · [Package sources]({{ '/projects/#benchtop-packages' | relative_url }})
