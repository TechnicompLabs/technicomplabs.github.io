---
title: Research
permalink: /research/
subtitle: Technicomp Labs studies how the design of hardware and software affects the performance and reliability of computer systems.
contents:
  - label: Private AI
    anchor: local-inference
  - label: Linux Release Engineering
    anchor: technicomp-benchtop-linux-tcbl
  - label: Emulation and Virtualization
    anchor: virtualization
  - label: Historical computing
    anchor: historical-systems
---
<h2 id="local-inference">Private AI</h2>

Galactus hosts a private AI assistant for research and software development. The first model to run on Galactus, Kimi K2.5, occupied 579 GiB. The server’s four GPUs have a combined 128 GB of VRAM. Most of the weights had to remain in system memory, so the early experiments measured the time spent reading those weights and transferring data to the GPUs.

The next experiments will examine how much of a research task smaller models running on several machines can perform. A model may locate a quotation on a particular page of a paper. A researcher still has to read the passage in context to determine whether it supports a claim. The comparisons will therefore include the time spent verifying the answer.

[Inference and research assistants]({{ '/research/private-ai/' | relative_url }}) · [Results by model]({{ site.data.notebooks.inference.url }}/blob/main/Test%20Results/Models/README.md)

<h2 id="technicomp-benchtop-linux-tcbl">Linux Release Engineering</h2>

Technicomp Benchtop Linux grew out of a study of the time between publication of a security fix and its availability to users of a Linux distribution.

A distribution may apply a fix to an older release without changing the upstream version number. An earlier release may also predate the introduction of the error. Examining the source code that shipped with each package establishes which releases contained the error and when each distribution corrected it.

The timing of updates also matters on a research workstation. Replacing a driver partway through an experiment can change the result. Benchtop separates updates to development tools from changes to the underlying operating system.

[Benchtop Linux]({{ '/benchtop/' | relative_url }}) · [Workstation design]({{ site.data.notebooks.benchtop.url }}/blob/main/System%20Design/System%20Core/Distro%20Vision.md)

<h2 id="virtualization">Emulation and Virtualization</h2>

For the [Benchtop installation tests]({{ '/blog/2026/12/benchtop-installation/' | relative_url }}), QEMU emulated an x86-64 PC on a Mac with Apple silicon. Two successive builds used the same virtual disk and firmware settings.

Linux containers let several services on Galactus use different software libraries while sharing the same processor and memory. Comparing memory bandwidth on the host and inside a container established a baseline for the inference experiments.

[Research Computing Infrastructure]({{ '/research/infrastructure/' | relative_url }}) · [Infrastructure notebook]({{ site.data.notebooks.infrastructure.url }})

<h2 id="historical-systems">Historical computing</h2>

Restoring a computer makes it possible to measure how its software performed on the fastest hardware available at the time. Connecting restored machines also provides a way to compare implementations of the network protocols they used.

[The computing collection]({{ '/collection/' | relative_url }}) · [Electronics workshop]({{ '/lab/#electronics' | relative_url }})
