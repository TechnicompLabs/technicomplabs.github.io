---
title: Research
permalink: /research/
subtitle: I study how software behaves on real hardware. The lab notebooks record the machine, the question, the measurements, and what changed my interpretation.
contents:
  - label: Local inference
    anchor: local-inference
  - label: Technicomp Benchtop Linux (TCBL)
    anchor: technicomp-benchtop-linux-tcbl
  - label: Historical systems
    anchor: historical-systems
---

<h2 id="local-inference">Local inference on Galactus</h2>

A large mixture-of-experts model can fit in system memory while exceeding the combined memory of four GPUs. Which work should the CPU and each GPU perform? How much time goes into moving weights, waiting for another operation, or computing the next token?

I measure prompt processing and token generation separately. In a July GLM-5.2 test, spreading work across all four GPUs barely changed prompt throughput. Pairing that change with the removal of a scheduler wait raised throughput from 104.97 to 119.36 tokens per second. Generation held at 5.51 tokens per second in the matched comparison.

[Read the July experiment](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-07-21-prefill-patch.md) · [Inspect the patches](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/tree/main/patches)

<figure>
  <a href="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}"><img src="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}" alt="Project Maya dashboard reporting 31.6 tokens per second for the last request and 28.0 across the session" width="1599" height="1185" loading="lazy"></a>
  <figcaption>Galactus running DeepSeek with Project Maya on October 24, 2026. The dashboard distinguishes the most recent request from the aggregate across 90 requests. Select the image for the full-size capture.</figcaption>
</figure>

In November I wanted to switch models without waiting several minutes for their weights to load. I gave two GPUs to DeepSeek-V4.1-Flash-1017 and two to GLM-5.3-Flash. In separate tuning runs they generated 29.0 and 21.5 tokens/s respectively. Simultaneous generation would be a different test because the two services share the EPYC processor and its memory channels.

[Two-GPU results and tested prompt lengths]({{ '/blog/2026/11/sharing-galactus/' | relative_url }}) · [Reproduction guide](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/REPRODUCE.md)

Later that month I tested what actually reached the model when I uploaded a document to Open WebUI. Docling could extract its text, but a request for a whole-document summary could still receive only a few retrieved passages. The record traces the difference between file conversion, retrieval, and sending the full text as context.

[Document ingestion and retrieval notes](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-11-11-to-15-docling-and-retrieval.md)

## Technicomp Benchtop Linux (TCBL)

I started Benchtop Linux while studying how Linux distributions deliver security fixes. When an upstream project fixes a flaw, how long does it take before a user can install the fix? A distribution that keeps an older package version can backport the fix to that version. An older release can also predate the code that introduced the flaw. Comparing version numbers alone misses both cases.

Those questions shaped two choices in Benchtop. Its applications and development tools follow openSUSE Tumbleweed. For the kernel, I plan to track a long-term support release maintained by the upstream Linux kernel project. The November alpha still uses Tumbleweed’s kernel. My research asks how each policy affects the time users spend exposed to vulnerabilities.

[Benchtop Linux project]({{ '/benchtop/' | relative_url }}) · [Distribution design notes](https://github.com/pauldmartinphd/benchtop-linux-notebook/blob/main/System%20Core/Distro%20Vision.md)

## Historical systems

Restoring a computer gives me a way to investigate its original design decisions. I work with period hardware, then explore what changes when a processor, storage device, or peripheral is upgraded. The collection includes several generations of Macintosh hardware as well as earlier Apple systems and consoles.

[Explore the collection]({{ '/collection/' | relative_url }}) · [See the repair facilities]({{ '/lab/' | relative_url }})
