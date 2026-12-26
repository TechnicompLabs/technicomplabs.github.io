---
title: Virtualization and homelab infrastructure
permalink: /research/infrastructure/
section: Research
kicker: Systems engineering
subtitle: Galactus hosts both day-to-day services and experiments. Separate software environments allow changes to one service while the others continue to use their existing libraries and tools.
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

In an unrestricted container, the STREAM benchmark measured memory bandwidth within 1% of the result on the host. Both tests ran a single workload. Measuring the cost of contention would require running several workloads at once.

[Machine configuration and STREAM results]({{ repo }}/blob/main/Model%20Hosting/Machines/galactus/README.md) · [Service configuration]({{ repo }}/blob/main/Lab%20Log/2026-11-11-openwebui-services-and-access.md)

## Model storage

By December, model files occupied 3.7 TiB of the inference container’s root filesystem. Moving the files to a separate ZFS dataset on the same pool made it possible to manage them independently. Mounting the dataset at `/models` inside the container preserved the paths in the inference configurations.

[Verifying the model storage migration]({{ '/blog/2026/12/model-storage/' | relative_url }})

## Installation tests

A virtual machine with a TPM and UEFI Secure Boot provided the same disk and firmware for two successive installations of Benchtop Linux. After the first installation, enabling discard through the encrypted volume required a manual change. The second test confirmed that the revised Agama profile enabled it automatically.

[Testing the Agama installation]({{ '/blog/2026/12/benchtop-installation/' | relative_url }}) · [Test scripts and output]({{ site.data.notebooks.benchtop.url }}/blob/main/Test%20Results/Agama%20VM/README.md)

## Notebook

{% assign book = site.data.notebooks.infrastructure %}
{% if book.url %}
[{{ book.title }} notebook]({{ book.url }})
{% else %}
A [virtualization and homelab infrastructure notebook]({{ '/notebooks/#infrastructure' | relative_url }}) is in preparation. The [inference]({{ repo }}) and [Benchtop]({{ site.data.notebooks.benchtop.url }}) notebooks contain the records of the experiments described here.
{% endif %}
