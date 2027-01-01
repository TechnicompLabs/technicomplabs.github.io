---
title: Technicomp Benchtop Linux
permalink: /benchtop/
section: Software
kicker: Workstation distribution · x86-64 alpha
subtitle: Benchtop is an immutable Linux workstation distribution based on openSUSE Tumbleweed. The lab uses the alpha for firmware analysis, software development and virtualization.
image: /assets/images/tc-benchtop-board.png
contents:
  - label: Workstation design
    anchor: the-workstation
  - label: Applications and updates
    anchor: applications-and-updates
  - label: Installation
    anchor: trying-the-alpha
  - label: Linux Release Engineering
    anchor: linux-release-engineering
  - label: Source and builds
    anchor: project-resources
---
{% assign repo = site.data.notebooks.benchtop.url %}
<figure class="artwork">
  <a href="{{ '/assets/images/tc-benchtop-board.png' | relative_url }}"><img src="{{ '/assets/images/tc-benchtop-board.png' | relative_url }}" width="3840" height="2400" alt="Technicomp Labs emblem on the navy Benchtop desktop background"></a>
  <figcaption>Default GNOME background and the <a href="{{ '/assets/images/tc-benchtop-l.png' | relative_url }}">light</a> and <a href="{{ '/assets/images/tc-benchtop-d.png' | relative_url }}">dark</a> alternatives. <a href="https://github.com/TechnicompLabs/benchtop-branding">Technicomp Labs</a>, <a href="{{ '/assets/images/COPYING.artwork.txt' | relative_url }}">CC BY-SA 4.0</a>.</figcaption>
</figure>

## The workstation

Benchtop grew out of [research on the delivery of security updates](#linux-release-engineering). A driver update in the middle of an experiment can affect the comparison between runs. Benchtop aims to give developers control over when to update the kernel or desktop while keeping their development tools current.

The initial package selection came from openSUSE Aeon. The lab builds the installation medium and packages from the tested openSUSE Tumbleweed snapshot. The alpha ships with Tumbleweed’s kernel and GNOME.

The plan is to offer an upstream long-term support kernel and retain the preceding GNOME release for as long as upstream supports it. A current kernel would remain available for newer hardware.

[Distribution design]({{ repo }}/blob/main/System%20Design/System%20Core/Distro%20Vision.md) · [Desktop and input]({{ repo }}/blob/main/System%20Design/UX%20and%20Desktop/README.md)

## Applications and updates

The root filesystem is read-only. `transactional-update` applies system changes to a new Btrfs snapshot. At the next boot, the user can start the updated system or return to a previous snapshot.

GNOME Software installs desktop applications from Flathub. The first time a user runs `brew`, Benchtop sets up Homebrew in that account. The user can then install command-line tools without creating a system snapshot. An AppImage backend for GNOME Software is under consideration.

## Trying the alpha

[Download an x86-64 installer from the openSUSE Build Service](https://download.opensuse.org/repositories/home:/technicomp:/benchtop:/installer/images/iso/)

The ISO boots the Agama network installer. Agama downloads the selected packages from the Tumbleweed and Benchtop repositories during installation. Consequently, two installations from the same ISO can contain different package versions. The installer offers optional disk encryption and TPM enrollment.

| Component | Minimum | Recommended |
| --- | --- | --- |
| x86-64-v3 processor | 4 cores | 8 cores |
| Memory | 16 GB | 32 GB or more |
| SSD | 256 GB | 1 TB |

The lab tests GNOME on Wayland with hardware acceleration and a display resolution of at least 1920 × 1080. The distribution may also run on systems below these specifications.

The [December installation tests]({{ '/blog/2026/12/benchtop-installation/' | relative_url }}) covered two successive builds in a UEFI virtual machine with Secure Boot and a TPM. The lab retired the earlier self-installing image and its tik installer on December 5.

## Linux Release Engineering

To measure how long it takes a [security fix to reach users]({{ '/research/#security' | relative_url }}), the lab first has to determine which releases of a package contained the error. A distribution may apply a fix to an older release without changing the upstream version number. An earlier release may also predate the introduction of the error.

Examining the source code distributed with each package makes it possible to identify the affected releases. For each affected distribution, the lab measures the interval between publication of the original fix and the first release of a corrected package.

## Project resources

{% if site.benchtop_site.live %}
[Benchtop Linux website]({{ site.benchtop_site.url }})
{% endif %}
[Development notebook]({{ repo }}) · [Build configuration]({{ repo }}/blob/main/System%20Design/Build%20and%20Packaging/README.md) · [Installer source](https://github.com/TechnicompLabs/benchtop-installer) · [Package sources]({{ '/projects/#benchtop-packages' | relative_url }})
