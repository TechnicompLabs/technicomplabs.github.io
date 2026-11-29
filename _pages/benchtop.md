---
title: Benchtop Linux
permalink: /benchtop/
section: Projects
kicker: Open-source project · Alpha
subtitle: An immutable Linux workstation derived from openSUSE Aeon and built on Tumbleweed.
---
## The workstation

The November alpha uses Tumbleweed’s kernel and GNOME packages. I plan to offer an upstream LTS kernel by default and a current kernel for newer hardware. The Blueprint desktop targets the preceding upstream-supported GNOME release so I can test its extensions before upgrading.

System updates take effect at the next boot. You can roll back to a previous snapshot. GNOME Software installs Flatpaks from Flathub, which the system configures at first login. Running `brew` for the first time sets up Homebrew in your home directory. AppImageHub support is planned.

## Trying the alpha

On the x86-64 USB image, choose **Create User** to try the workstation from the stick or **Install Benchtop** to run the tik installer. The installer copies accounts created on the stick and offers optional packages for programming or remote administration. On November 28, the experimental Agama network installer booted in a UEFI virtual machine and resolved the packages. The test stopped before disk installation.

| x86-64 hardware | Minimum | Recommended |
| --- | --- | --- |
| x86-64-v3 processor | 4 cores | 8 cores |
| Memory | 16 GB | 32 GB or more |
| SSD | 256 GB | 1 TB |

[USB image documentation](https://github.com/TechnicompLabs/benchtop-image) · [Installer development](https://github.com/TechnicompLabs/benchtop-installer) · [Build configuration](https://github.com/pauldmartinphd/benchtop-linux-notebook/blob/main/Build%20Configuration.md)

## Project resources

{% if site.benchtop_site.live %}
[Benchtop Linux website]({{ site.benchtop_site.url }})
{% endif %}

[Alpha builds on the openSUSE Build Service](https://download.opensuse.org/pub/opensuse/repositories/home:/technicomp:/benchtop:/images/openSUSE_Tumbleweed/) · [Source repositories](https://github.com/TechnicompLabs) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)
