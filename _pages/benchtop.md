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

The x86-64 alpha installs over the network from a USB stick, with an installer based on Agama. It offers optional packages for programming or remote administration, and optional disk encryption with a password and the TPM. In December the installer passed in a UEFI virtual machine with Secure Boot and a TPM. I have not yet tested it on physical hardware. The earlier USB image and its tik installer are retired.

| x86-64 hardware | Minimum | Recommended |
| --- | --- | --- |
| x86-64-v3 processor | 4 cores | 8 cores |
| Memory | 16 GB | 32 GB or more |
| SSD | 256 GB | 1 TB |

[Installer](https://github.com/TechnicompLabs/benchtop-installer) · [Build configuration](https://github.com/pauldmartinphd/benchtop-linux-notebook/blob/main/Build%20Configuration.md)

## Project resources

{% if site.benchtop_site.live %}
[Benchtop Linux website]({{ site.benchtop_site.url }})
{% endif %}

[Alpha builds on the openSUSE Build Service](https://download.opensuse.org/repositories/home:/technicomp:/benchtop:/installer/images/iso/) · [Source repositories](https://github.com/TechnicompLabs) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)
