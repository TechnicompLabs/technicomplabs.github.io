---
title: Dividing four GPUs between two models
topics: [systems]
excerpt: Two GPUs per model allowed DeepSeek and GLM to stay resident on Galactus. The notebook records what was measured for each.
---

Keeping two models resident on Galactus makes it possible to switch between them without reloading their weights. A DeepSeek load took 298 seconds in one November 9 run. I split the four Radeon Pro V620s between two Project Maya services and used separate benchmarks to choose settings for each.

| Model | GPUs | Mean generation rate in its two-GPU tuning run |
| --- | --- | ---: |
| DeepSeek-V4.1-Flash-1017 | 0–1 | 29.0 tokens/s |
| GLM-5.3-Flash | 2–3 | 21.5 tokens/s |

DeepSeek kept its Q8 weights. In a later test, computing dense prompt projections with FP16 output gave a median 589.70 tokens/s at the 32K prompt target. GLM kept its Q4 weights and used an INT8 attention cache. Its prompt processing averaged about 292 tokens/s at both the 32K and 64K targets. These longer-prompt tests were separate from the generation benchmarks above.

Both services were configured for 1,048,576 tokens. The long-prompt tests covered only the lengths reported above and shorter inputs. The services share a CPU and system memory, and I have yet to measure their throughput during overlapping requests or the effect of the precision settings on answer quality.

[Deployment record](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-11-10-maya-dual-model-production.md) · [DeepSeek prefill measurements](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-11-09-deepseek-fp16-prefill.md) · [GLM cache comparison](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-11-09-glm-flash-kv-cache.md)
