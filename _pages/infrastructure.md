---
title: Research Computing Infrastructure
permalink: /research/infrastructure/
section: Research
kicker: Computer Systems and Architecture
subtitle: The lab uses containers to isolate services, virtual machines to repeat installations and emulators to study software written for other computers.
contents:
  - label: Service placement
    anchor: service-placement
  - label: Storage
    anchor: model-storage
  - label: Installation tests
    anchor: installation-tests
  - label: Historical systems
    anchor: historical-systems
  - label: Notebook
    anchor: notebook
---
{% assign repo = site.data.notebooks.inference.url %}
{% assign book = site.data.notebooks.infrastructure %}
## Service placement

On [Galactus]({{ '/lab/#galactus' | relative_url }}), Proxmox hosts separate Linux containers for inference, document conversion and code execution. Updating the libraries that Docling uses to convert a PDF leaves the environment in which Maya loads a model unchanged.

<figure class="architecture">
  <div class="host-label">Galactus · Proxmox</div>
  <dl>
    <div><dt>Open WebUI and Maya</dt><dd>Model inference<br>Four Radeon Pro V620s</dd></div>
    <div><dt>Docling</dt><dd>Document conversion<br>CPU only</dd></div>
    <div><dt>Open Terminal</dt><dd>Command execution<br>Python and files</dd></div>
  </dl>
  <div class="host-label">Shared EPYC 7713 processor and 2 TB of system RAM</div>
  <figcaption>Each service has its own software environment. All three share the memory channels on Galactus.</figcaption>
</figure>

In July, the [16-thread STREAM results]({{ book.url }}/blob/main/Test%20Results/Memory%20Bandwidth.md) in an unrestricted container differed from the host results by 0.92–1.84% across four kernels. In a separate run inside the container, changing thread placement reduced the Copy rate by 41.2%. Both comparisons used a single workload. The effect of running several services under load remains an open question.

[Galactus configuration]({{ book.url }}/blob/main/Infrastructure/Galactus.md) · [Service configuration]({{ repo }}/blob/main/Lab%20Log/2026-11-11-openwebui-services-and-access.md)

<h2 id="model-storage">Storage</h2>

On Galactus, a separate ZFS dataset lets the lab manage persistent storage independently of a container’s root filesystem. After the move, the original directory still existed beneath the mount. [Checking the mounted filesystem]({{ '/blog/2026/12/model-storage/' | relative_url }}) established which copy the application was using.

On the separate storage server, a [drive survey]({{ book.url }}/blob/main/Test%20Results/Drive%20Health.md) found a disk that repeatedly failed its self-tests while ZFS reported the array online. The notebook compares three readings from the same drive.

## Installation tests

For [two installations of Benchtop Linux]({{ book.url }}/blob/main/Test%20Results/Installation.md), QEMU emulated the same x86-64 PC on a Mac with Apple silicon. Both tests used a virtual TPM and UEFI Secure Boot. After the first installation, enabling discard through the encrypted volume required a manual change. The second test confirmed that the revised Agama profile enabled it automatically.

[Testing the Agama installation]({{ '/blog/2026/12/benchtop-installation/' | relative_url }}) · [Test scripts and output]({{ site.data.notebooks.benchtop.url }}/blob/main/Test%20Results/Agama%20VM/README.md)

## Historical systems

[Borg]({{ book.url }}/blob/main/Infrastructure/Borg.md) is a proposed virtualization platform for running older operating systems with physical graphics and sound cards. [RetroQEMU]({{ book.url }}/blob/main/Infrastructure/RetroQEMU.md) examines how independently developed implementations of historical machines could share a QEMU source tree. The first comparison covered eight development branches.

## Notebook

[Research Computing Infrastructure Notebook]({{ book.url }}) · [Lab log]({{ book.url }}{{ book.links['Lab log'] }}) · [Test results]({{ book.url }}{{ book.links['Test results'] }}) · [Investigations]({{ book.url }}{{ book.links['Investigations'] }})
