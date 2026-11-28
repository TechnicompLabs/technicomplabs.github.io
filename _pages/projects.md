---
title: Open-source projects
permalink: /projects/
subtitle: Operating system builds, experimental patches, and the design records that explain them.
---
## Technicomp Benchtop Linux

Benchtop is an immutable workstation distribution derived from openSUSE Aeon. A transactional base image holds the drivers, desktop, and system tools. Applications and project-specific software live in the user’s account, a container, or a virtual machine. The development notebook records the decisions behind that boundary.

[Project overview]({{ '/benchtop/' | relative_url }}) · [Package sources](https://github.com/TechnicompLabs) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)

## llama.cpp scheduler experiments

On Galactus, I tested how llama.cpp schedules expert computation across GPUs when model weights reside in system memory. The repository includes the patches, controlled comparisons, and unsuccessful variants. The July patch improved prompt processing for the tested workload. The same test found no improvement in token generation.

[Experiment and results]({{ '/research/#local-inference' | relative_url }}) · [Patch source](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/tree/main/patches)
