---
title: Benchtop Linux
permalink: /benchtop/
section: Projects
kicker: Open-source project · Alpha
subtitle: An immutable Linux workstation derived from openSUSE Aeon and built on Tumbleweed.
---
## The workstation

Benchtop’s release policy pairs rolling Tumbleweed compilers and libraries with an LTS kernel by default and a current kernel for newer hardware. The Blueprint Environment targets the previous upstream-supported GNOME release so its extensions can be tested together before a desktop upgrade.

System updates prepare a new Btrfs snapshot that takes effect at the next boot. A previous snapshot remains available for rollback. The image includes Flatpak support in GNOME Software and the `brew` command for additional tools. Flathub is configured for each user at first login, and the first invocation of `brew` sets up Homebrew in that user’s home directory. The application design also brings AppImages from AppImageHub into the same graphical software manager.

## Trying the alpha

The November alpha uses Tumbleweed’s `kernel-default`. The custom kernel, GNOME release pin, and AppImageHub backend are still in development. The x86-64 USB image offers two choices at login. **Create User** lets you try the workstation from the stick. **Install Benchtop** starts the tik installer and offers optional programming-language and remote-administration packages. Accounts created on the stick carry over to systems installed from it. A network installer based on Agama is in development.

[USB image documentation](https://github.com/TechnicompLabs/benchtop-image) · [Installer development](https://github.com/TechnicompLabs/benchtop-installer) · [Build configuration](https://github.com/pauldmartinphd/benchtop-linux-notebook/blob/main/Build%20Configuration.md)

## Project resources

{% if site.benchtop_site.live %}
[Benchtop Linux website]({{ site.benchtop_site.url }})
{% endif %}

[Alpha builds on the openSUSE Build Service](https://download.opensuse.org/pub/opensuse/repositories/home:/technicomp:/benchtop:/images/openSUSE_Tumbleweed/) · [Source repositories](https://github.com/TechnicompLabs) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)
