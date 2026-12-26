---
title: Checking a Benchtop installation after the first boot
topics: [open-source-infrastructure]
excerpt: I installed Benchtop twice in the same virtual machine to check which changes to the Agama profile reached the installed system.
---
On December 4 I installed [Technicomp Benchtop Linux]({{ '/benchtop/' | relative_url }}) in a virtual machine with UEFI Secure Boot and a TPM. Agama completed the installation and I logged in to GNOME. I wanted to determine which of the settings I had specified in the installation profile had actually taken effect.

## First installation

On Build15.8 the TPM unlocked the encrypted root volume. However, discard requests could not pass through the encrypted device, and SELinux prevented the service that provides power profiles from writing to its log directory.

I modified `crypttab` and rebuilt the initial RAM disk to test the first change. For the second, I corrected the label on the log directory. I then wanted to know whether the next installation would work without either manual correction.

## Second installation

I installed Build16.1 on the same virtual disk, checked the resulting system and restarted it. The TPM unlocked the volume on both occasions. The installation profile had enabled discard through LUKS, Btrfs mounted with `discard=async`, and both `tuned` and `tuned-ppd` were running.

I ran the tests in UTM on an Apple silicon Mac, with QEMU emulating an x86-64 PC. The second installation took approximately 62 minutes. That time includes the cost of emulation and downloading packages over the network.

[Build15.8]({{ site.data.notebooks.benchtop.url }}/blob/main/Test%20Results/Agama%20VM/Build15.8.md) · [Build16.1]({{ site.data.notebooks.benchtop.url }}/blob/main/Test%20Results/Agama%20VM/Build16.1.md) · [Test scripts and raw output]({{ site.data.notebooks.benchtop.url }}/blob/main/Test%20Results/Agama%20VM/README.md)
