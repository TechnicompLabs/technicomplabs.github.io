---
title: Benchtop Linux
permalink: /benchtop/
section: Projects
kicker: Open-source project · Alpha
subtitle: An immutable Linux workstation derived from openSUSE Aeon and built on Tumbleweed.
---
## The workstation

Benchtop combines a rolling userspace with a more conservative kernel and desktop. Compilers and development tools follow Tumbleweed. The LTS kernel is the default, with a current kernel available for newer hardware. The Blueprint Environment follows the previous supported GNOME release.

The system image contains hardware integration, toolchains, and privileged services. Updates create a new snapshot that can be rolled back. Users install graphical applications and additional command-line tools in their own accounts. Containers and virtual machines provide environments for projects that need a different system configuration.

## Project resources

{% if site.benchtop_site.live %}
[Benchtop Linux website]({{ site.benchtop_site.url }})
{% endif %}

[Alpha builds on the openSUSE Build Service](https://download.opensuse.org/pub/opensuse/repositories/home:/technicomp:/benchtop:/images/openSUSE_Tumbleweed/) · [Source repositories](https://github.com/TechnicompLabs) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)
