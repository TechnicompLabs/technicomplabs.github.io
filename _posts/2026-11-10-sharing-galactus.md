---
title: Dividing four GPUs between two models
topics: [systems]
excerpt: Two GPUs per model allowed DeepSeek and GLM to stay resident on Galactus. The notebook records what was measured for each.
---

Keeping two models resident on Galactus makes it possible to switch between them without reloading their weights. The selected configuration assigns GPUs 0–1 to DeepSeek-V4.1-Flash and GPUs 2–3 to GLM-5.3-Flash. The two services share the EPYC processor and system memory.

I benchmarked the models separately when selecting the configurations. A throughput estimate for overlapping requests would require another experiment to measure contention for those shared resources.

[Configuration and measurement limits](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-11-10-maya-dual-model-production.md)
