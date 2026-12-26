---
title: Virtualization and homelab infrastructure
permalink: /research/infrastructure/
section: Research
kicker: Systems engineering
subtitle: I use the same equipment to run services I rely on and to conduct experiments that may require me to replace or reconfigure those services.
contents:
  - label: Service placement
    anchor: service-placement
  - label: Model storage
    anchor: model-storage
  - label: Installation tests
    anchor: installation-tests
  - label: Notebook
    anchor: notebook
---
{% assign repo = site.data.notebooks.inference.url %}
## Service placement

On [Galactus]({{ '/lab/#galactus' | relative_url }}) I use Proxmox to maintain separate Linux containers for inference, document conversion and code execution. I can change the libraries that Docling uses to convert a PDF without changing the environment in which Maya loads a model.

<figure class="architecture">
  <div class="host-label">Galactus · Proxmox</div>
  <dl>
    <div><dt>Open WebUI and Maya</dt><dd>Model inference<br>Four Radeon Pro V620s</dd></div>
    <div><dt>Docling</dt><dd>Document conversion<br>CPU only</dd></div>
    <div><dt>Open Terminal</dt><dd>Command execution<br>Python and files</dd></div>
  </dl>
  <div class="host-label">Shared EPYC 7713 processor and 2 TB of system RAM</div>
  <figcaption>I run the inference, conversion and terminal services in separate Linux containers on the same host.</figcaption>
</figure>

The containers still compete for memory bandwidth. When I ran STREAM in an unrestricted container, I measured bandwidth within 1% of the host result. This comparison tells me how quickly a single workload could access memory. I would have to repeat the measurement with concurrent workloads to determine the cost of contention.

[Machine configuration and STREAM results]({{ repo }}/blob/main/Model%20Hosting/Machines/galactus/README.md) · [Service configuration]({{ repo }}/blob/main/Lab%20Log/2026-11-11-openwebui-services-and-access.md)

## Model storage

By December, the model files accounted for almost all of the space in the inference container’s root filesystem. Since I wanted to manage them independently, I moved the files to a separate ZFS dataset on the same pool. I mounted the new directory at `/models` inside the container so that the paths in the inference configurations would remain valid.

[How I verified the migration]({{ '/blog/2026/12/model-storage/' | relative_url }})

## Installation tests

For Benchtop Linux I need control over the disk, firmware and boot sequence. I used a virtual machine with a TPM and UEFI Secure Boot to install two successive builds on the same virtual disk. This allowed me to check whether a correction I had tried by hand on the first installation took effect automatically on the second.

[Testing the Agama installation]({{ '/blog/2026/12/benchtop-installation/' | relative_url }}) · [Test scripts and output]({{ site.data.notebooks.benchtop.url }}/blob/main/Test%20Results/Agama%20VM/README.md)

## Notebook

{% assign book = site.data.notebooks.infrastructure %}
{% if book.url %}
[{{ book.title }} notebook]({{ book.url }})
{% else %}
I am starting a [virtualization and homelab infrastructure notebook]({{ '/notebooks/#infrastructure' | relative_url }}). The records of the experiments above are in the [inference]({{ repo }}) and [Benchtop]({{ site.data.notebooks.benchtop.url }}) notebooks.
{% endif %}
