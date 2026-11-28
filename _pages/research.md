---
title: Research
permalink: /research/
subtitle: I study how software behaves on real hardware. The lab notebooks record the machine, the question, the measurements, and what changed my interpretation.
contents:
  - label: Local inference
    anchor: local-inference
  - label: Workstation systems
    anchor: workstation-systems
  - label: Historical systems
    anchor: historical-systems
---

<h2 id="local-inference">Local inference on Galactus</h2>

A large mixture-of-experts model can fit in system memory while exceeding the combined memory of four GPUs. Which work should the CPU and each GPU perform? How much time goes into moving weights, waiting for another operation, or computing the next token?

I measure prompt processing and token generation separately. In a July GLM-5.2 test, spreading work across all four GPUs barely changed prompt throughput. Pairing that change with the removal of a scheduler wait raised throughput from 104.97 to 119.36 tokens per second. Generation held at 5.51 tokens per second in the matched comparison. Those measurements narrow the result to one stage of inference on this configuration.

[Read the July experiment](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-07-21-prefill-patch.md) · [Inspect the patches](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/tree/main/patches)

<figure>
  <a href="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}"><img src="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}" alt="Project Maya dashboard reporting 31.6 tokens per second for the last request and 28.0 across the session" width="1599" height="1185" loading="lazy"></a>
  <figcaption>Galactus running DeepSeek with Project Maya on October 24, 2026. The dashboard distinguishes the most recent request from the aggregate across 90 requests. Select the image for the full-size capture.</figcaption>
</figure>

In November I divided the GPUs between two resident models. That made switching between them practical. The notebook identifies which settings came from separate benchmarks and leaves throughput during simultaneous generation as an open question.

[Read the two-model configuration](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-11-10-maya-dual-model-production.md) · [Reproduction guide](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/REPRODUCE.md)

## Workstation systems

A workstation may finish a background job quickly and still hesitate when its user switches windows. Benchtop Linux gives me a working system in which to investigate that tradeoff. Its design notebook covers desktop behavior, scheduling policy, and the choice of which parts of a rolling distribution to stabilize.

[Benchtop Linux]({{ '/benchtop/' | relative_url }}) · [Development notebook](https://github.com/pauldmartinphd/benchtop-linux-notebook)

## Historical systems

Restoring a computer gives me a way to investigate its original design decisions. I work with period hardware, then explore what changes when a processor, storage device, or peripheral is upgraded. The collection includes several generations of Macintosh hardware as well as earlier Apple systems and consoles.

[Explore the collection]({{ '/collection/' | relative_url }}) · [See the repair facilities]({{ '/lab/' | relative_url }})
