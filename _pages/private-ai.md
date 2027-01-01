---
title: Private AI
permalink: /research/private-ai/
section: Research
program: /research/artificial-intelligence/
subtitle: Galactus runs a private AI assistant for research and open source development. Local inference gives the researcher control over which documents and source code to share with third parties.
contents:
  - label: Model placement
    anchor: model-placement
  - label: Sharing the server
    anchor: sharing-the-server
  - label: Research tasks
    anchor: research-tasks
  - label: Experimental record
    anchor: experimental-record
image: /assets/images/galactus-build.jpg
---
{% assign repo = site.data.notebooks.inference.url %}
## Model placement

The first model to run on [Galactus]({{ '/lab/#galactus' | relative_url }}), [Kimi K2.5]({{ repo }}/blob/main/Test%20Results/Models/kimi-k2.5.md), occupied 579 GiB. Each of the four GPUs has 32 GB of VRAM. [llama.cpp reported 30,704 MiB per GPU]({{ repo }}/blob/main/Lab%20Log/2026-07-14-0700-baselines-and-memory-bandwidth.md). Most of the weights therefore had to remain in system RAM. At the highest generation rate measured in March, a 1,000-token response would have taken 250 seconds.

The Qwen 3.5 397B experiments tested the effect of system memory on generation. Replacing the mix of memory modules with a matched set increased the rate from 8.5 to 12.4–12.7 tokens per second. Both configurations kept the experts from the same 24 layers on the GPUs.

A separate [experiment with the llama.cpp scheduler]({{ '/blog/2026/07/galactus-prefill/' | relative_url }}) tested how much work the four GPUs could perform in parallel. Removing a wait in the scheduler improved prompt processing for GLM-5.2 without a measurable change in generation rate.

[Early memory tests]({{ repo }}/blob/main/Lab%20Log/2026-03-23-galactus-build.md) · [Inference engines]({{ repo }}/blob/main/Model%20Hosting/Inference/Inference%20Engines.md)

<figure>
  <a href="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}"><img src="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}" alt="Project Maya showing 31.6 tokens per second for the most recent DeepSeek request and 28.0 across the session" width="1599" height="1185" loading="lazy"></a>
  <figcaption>DeepSeek on Galactus, October 24, 2026. Project Maya reports the last request separately from the aggregate across 90 requests.</figcaption>
</figure>

## Sharing the server

Loading a model can take considerably longer than answering a question. In one November test, DeepSeek took 298 seconds to load. Assigning two GPUs to each model allowed DeepSeek and GLM to remain in memory between requests.

| November 2026 configuration | V620s | Mean generation rate |
| --- | --- | ---: |
| DeepSeek-V4.1-Flash-1017 | 0 and 1 | 29.0 tokens/s |
| GLM-5.3-Flash | 2 and 3 | 21.5 tokens/s |

The [November benchmarks]({{ '/blog/2026/11/sharing-galactus/' | relative_url }}) timed each model separately. The services share a processor and memory channels. A concurrent test is necessary to determine whether competition for those resources affects either model.

The [December tests of DeepSeek 1214]({{ '/blog/2026/12/deepseek-1214/' | relative_url }}) used all four GPUs. The next planned experiment pairs DeepSeek-V4.1-Flash-1214 with Mistral 5 Flash (NemoChonk Flash) to measure how the models perform when they share the server.

## Research tasks

The assistant can search documents, run Python programs and return the files they produce. In an early summarization test, [Docling extracted the text]({{ repo }}/blob/main/Lab%20Log/2026-11-11-to-15-docling-and-retrieval.md), but the excerpts Open WebUI sent to the model omitted relevant passages. A faster model would have received the same incomplete information.

The lab is extending the system to run models on several servers. In [one experiment]({{ repo }}/blob/main/Lab%20Log/2026-12-10-hermes-delegation.md), DeepSeek asked Qwen4 to identify the command-line tools available on a Mac. The record shows that Qwen4 ran the command and returned the result. The planned comparison will measure how long a complete research task takes with and without delegation, including the time a researcher spends verifying the answer.

Development of [Benchtop Linux]({{ '/benchtop/' | relative_url }}) will provide a practical test of the assistant’s ability to examine unfamiliar source code and interpret test results.

## Experimental record

[LLM Performance Engineering Notebook]({{ repo }}) · [Results by model]({{ repo }}/blob/main/Test%20Results/Models/README.md) · [Proposed comparison of model routing strategies]({{ repo }}/blob/main/Model%20Hosting/Agents/Model%20Routing.md) · [Methods and reproduction]({{ repo }}/blob/main/Test%20Results/REPRODUCE.md)
