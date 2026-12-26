---
title: Research
permalink: /research/
subtitle: I study how decisions about hardware, operating systems and application software affect the performance and reliability of the systems I use.
contents:
  - label: Private AI
    anchor: local-inference
  - label: Linux and software updates
    anchor: technicomp-benchtop-linux-tcbl
  - label: Virtualization
    anchor: virtualization
  - label: Historical computing
    anchor: historical-systems
---
<h2 id="local-inference">Private AI</h2>

The first model I ran on Galactus occupied 579 GiB. The four GPUs together had about 120 GiB of memory. I began by measuring how much time the processor spent reading weights from system memory and transferring data to the GPUs. I now use the server to host a personal assistant for my research and software development.

I am now interested in how much of a research task I can assign to smaller models running on several machines. For example, I can check that a quotation occurs on a particular page of a paper. Determining whether the quotation supports a statement in a report requires me to consider the context in which the author made it. I want to account for the time I spend checking that work when I compare models.

[Inference and research assistants]({{ '/research/private-ai/' | relative_url }}) · [Results by model]({{ site.data.notebooks.inference.url }}/blob/main/Test%20Results/Models/README.md)

<h2 id="technicomp-benchtop-linux-tcbl">Linux and software updates</h2>

I began developing Technicomp Benchtop Linux while studying the interval between the publication of a security fix and its availability to the users of a Linux distribution.

A distribution may apply the fix to an older release of the software and retain the original version number. Conversely, the version it distributes may predate the introduction of the error. I examine the source that the distribution shipped to determine which releases to include in the comparison and when each incorporated the fix.

In designing Benchtop, I had a related problem. I wanted current development tools, but replacing a driver or the desktop in the middle of an experiment could change the behavior I was measuring.

[Benchtop Linux]({{ '/benchtop/' | relative_url }}) · [Workstation design]({{ site.data.notebooks.benchtop.url }}/blob/main/System%20Design/System%20Core/Distro%20Vision.md)

## Virtualization

I use virtual machines to repeat installations on a known disk configuration and Linux containers to separate services on a running system. On Galactus, I measured memory bandwidth both on the host and in the container before interpreting the results of the inference experiments.

[Virtualization and homelab infrastructure]({{ '/research/infrastructure/' | relative_url }})

<h2 id="historical-systems">Historical computing</h2>

I study the history of computing through the hardware, software and protocols of earlier systems. Restoring a machine lets me run software on the hardware for which its authors wrote it. I am particularly interested in the performance of the fastest configurations available in each generation.

[The computing collection]({{ '/collection/' | relative_url }}) · [Electronics workshop]({{ '/lab/#electronics' | relative_url }})
