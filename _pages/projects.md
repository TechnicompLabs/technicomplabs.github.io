---
title: Open-source projects
permalink: /projects/
subtitle: Operating system builds, experimental patches, and the design records that explain them.
---
## Technicomp Benchtop Linux

Benchtop is an immutable workstation distribution derived from openSUSE Aeon. Its packages integrate the GNOME desktop with system services. For example, Benchtop Focus Priority tells System76 Scheduler which window has focus so it can adjust the priority of the application at the keyboard.

[Project overview]({{ '/benchtop/' | relative_url }}) · [Focus Priority and scheduler packages](https://github.com/TechnicompLabs/benchtop-scheduler) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)

## llama.cpp scheduler experiments

On Galactus, I tested how llama.cpp schedules expert computation across GPUs when model weights reside in system memory. The repository includes the patches, controlled comparisons, and unsuccessful variants. The July patch improved prompt processing for the tested workload. The same test found no improvement in token generation.

I later compared an experimental AMD fork called llamda with upstream llama.cpp. The builds identified by revision produced nearly identical throughput in the October comparison, and I withdrew the performance announcement.

[July experiment]({{ '/blog/2026/07/galactus-prefill/' | relative_url }}) · [Patch source](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/tree/main/patches) · [October fork comparison](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-10-29-llamda-experimental-fork-retrospective.md)
