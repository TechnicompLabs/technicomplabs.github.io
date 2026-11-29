---
title: Open-source projects
permalink: /projects/
subtitle: Source code and design notes for my systems work.
---
## Technicomp Benchtop Linux

Benchtop is an immutable workstation distribution derived from openSUSE Aeon. Its Focus Priority extension tells System76 Scheduler which application has keyboard focus.

[Project overview]({{ '/benchtop/' | relative_url }}) · [Focus Priority and scheduler packages](https://github.com/TechnicompLabs/benchtop-scheduler) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)

## llama.cpp scheduler experiments

On Galactus, I tested how llama.cpp schedules work across GPUs when model weights reside in system RAM. My July patch improved prompt processing on GLM-5.2. Token generation ran at the same speed.

I later compared an experimental AMD fork called llamda with upstream llama.cpp. The builds identified by revision produced nearly identical throughput in the October comparison, and I withdrew the performance announcement.

[July experiment]({{ '/blog/2026/07/galactus-prefill/' | relative_url }}) · [Patch source](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/tree/main/patches) · [October fork comparison](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-10-29-llamda-experimental-fork-retrospective.md)
