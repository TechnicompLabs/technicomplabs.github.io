---
title: Research
permalink: /research/
subtitle: I study how software behaves on the hardware that runs it.
contents:
  - label: Local inference
    anchor: local-inference
  - label: Technicomp Benchtop Linux (TCBL)
    anchor: technicomp-benchtop-linux-tcbl
  - label: Historical systems
    anchor: historical-systems
---

<h2 id="local-inference">Local inference on Galactus</h2>

The models I run on Galactus fit in system RAM but exceed the combined memory of its four GPUs. I test how to divide the work between the CPU and GPUs.

In July I tested a change to the llama.cpp scheduler with GLM-5.2. Spreading work across four GPUs barely affected prompt processing. Removing a scheduler wait as well raised throughput from 104.97 to 119.36 tokens per second. Generation held at 5.51 tokens per second.

[Read the July experiment](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-07-21-prefill-patch.md) · [Inspect the patches](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/tree/main/patches)

<figure>
  <a href="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}"><img src="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}" alt="Project Maya dashboard reporting 31.6 tokens per second for the last request and 28.0 across the session" width="1599" height="1185" loading="lazy"></a>
  <figcaption>Galactus running DeepSeek with Project Maya on October 24, 2026. The dashboard distinguishes the most recent request from the aggregate across 90 requests. Select the image for the full-size capture.</figcaption>
</figure>

In November I wanted to switch models without waiting several minutes for their weights to load. I gave two GPUs to DeepSeek-V4.1-Flash-1017 and two to GLM-5.3-Flash. In separate tuning runs they generated 29.0 and 21.5 tokens/s respectively. Simultaneous generation would be a different test because the two services share the EPYC processor and its memory channels.

[Two-GPU results and tested prompt lengths]({{ '/blog/2026/11/sharing-galactus/' | relative_url }}) · [Reproduction guide](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/REPRODUCE.md)

In November I traced what Open WebUI sent to the model when I asked it to summarize an uploaded document. Docling extracted the full text, but the model sometimes received only a few passages.

[Document ingestion and retrieval notes](https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-11-11-to-15-docling-and-retrieval.md)

## Technicomp Benchtop Linux (TCBL)

I started Benchtop Linux while studying how long it takes an upstream security fix to reach Linux users. I check each distribution’s source for backported fixes and exclude releases that never shipped the vulnerable code.

Benchtop’s applications and development tools follow openSUSE Tumbleweed. The November alpha also uses Tumbleweed’s kernel. I plan to use an upstream long-term support kernel by default.

[Benchtop Linux project]({{ '/benchtop/' | relative_url }}) · [Distribution design notes](https://github.com/pauldmartinphd/benchtop-linux-notebook/blob/main/System%20Core/Distro%20Vision.md)

## Historical systems

I restore historical computers to see how they perform on their original hardware and what changes after an upgrade. The collection includes early Apple computers and several generations of Macintosh.

[Explore the collection]({{ '/collection/' | relative_url }}) · [See the repair facilities]({{ '/lab/' | relative_url }})
