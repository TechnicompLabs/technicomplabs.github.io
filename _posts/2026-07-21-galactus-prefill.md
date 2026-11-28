---
title: Isolating a scheduler wait on Galactus
topics: [systems]
excerpt: Spreading work across four GPUs explained little of the prefill improvement. A second change removed a wait in the scheduler.
---

A July comparison on Galactus tested three versions of the llama.cpp scheduler with GLM-5.2. The first used the original scheduler. The second distributed offloaded expert computation across the GPUs. The third also removed a wait for routing information.

| Scheduler configuration | Prompt processing, tokens/s |
| --- | ---: |
| Original | 104.97 |
| Distributed work | 105.71 |
| Distributed work with the wait removed | 119.36 |

The combined change improved prompt processing by 13.7% on the tested build. Token generation measured 5.51 tokens per second both before and after the patch under the same placement. Galactus had 1 TB of system memory for this test.

[Experiment record and benchmark configuration](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-07-21-prefill-patch.md)
