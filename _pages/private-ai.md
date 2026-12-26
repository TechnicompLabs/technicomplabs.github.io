---
title: Private AI
permalink: /research/private-ai/
section: Research
kicker: Computer systems research
subtitle: I built Galactus so I could use a personal AI assistant across my research and open source projects and control which documents and source code I disclose to third parties.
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

The [Kimi K2.5 model]({{ repo }}/blob/main/Test%20Results/Models/kimi-k2.5.md) I first ran on [Galactus]({{ '/lab/#galactus' | relative_url }}) occupied 579 GiB. Each of the four GPUs has 32 GB of VRAM. [llama.cpp reported 30,704 MiB per GPU]({{ repo }}/blob/main/Lab%20Log/2026-07-14-0700-baselines-and-memory-bandwidth.md). At the highest rate I measured in March, it would have taken 250 seconds to generate 1,000 tokens. Since most of the weights had to remain in system RAM, I began measuring the effect of memory bandwidth on generation.

With Qwen 3.5 397B, I replaced the mixed memory modules and kept the experts from the same 24 layers on the GPUs. Generation increased from 8.5 to between 12.4 and 12.7 tokens per second. Later, I [modified the llama.cpp scheduler]({{ '/blog/2026/07/galactus-prefill/' | relative_url }}) to overlap work on the four cards. Removing a wait improved the rate at which GLM-5.2 processed a prompt, with no measurable change in generation.

[Early memory tests]({{ repo }}/blob/main/Lab%20Log/2026-03-23-galactus-build.md) · [Inference engines]({{ repo }}/blob/main/Model%20Hosting/Inference/Inference%20Engines.md)

<figure>
  <a href="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}"><img src="{{ '/assets/images/2026-10-24-maya-deepseek-dashboard.png' | relative_url }}" alt="Project Maya showing 31.6 tokens per second for the most recent DeepSeek request and 28.0 across the session" width="1599" height="1185" loading="lazy"></a>
  <figcaption>DeepSeek on Galactus, October 24, 2026. Project Maya reports the last request separately from the aggregate across 90 requests.</figcaption>
</figure>

## Sharing the server

As inference improved, loading a model could take considerably longer than answering a question. In one November test it took 298 seconds to load DeepSeek. I assigned two cards to DeepSeek and the other two to GLM so that I could switch between them without reloading either model.

| November 2026 configuration | V620s | Mean generation rate |
| --- | --- | ---: |
| DeepSeek-V4.1-Flash-1017 | 0 and 1 | 29.0 tokens/s |
| GLM-5.3-Flash | 2 and 3 | 21.5 tokens/s |

I [timed each model separately]({{ '/blog/2026/11/sharing-galactus/' | relative_url }}). Although the two services had their own GPUs, both used the same processor and memory channels. Their individual rates give me little information about the effect of running two requests at once.

In December I used all four cards to [test DeepSeek 1214]({{ '/blog/2026/12/deepseek-1214/' | relative_url }}). I plan to divide the cards between DeepSeek-V4.1-Flash-1214 and Mistral 5 Flash (NemoChonk Flash). I have yet to measure their performance together.

## Research tasks

I can now use the assistant to search my documents, execute Python programs and return the files they produce. In an early test, I asked it to summarize a document. [Docling extracted the text]({{ repo }}/blob/main/Lab%20Log/2026-11-11-to-15-docling-and-retrieval.md), but Open WebUI supplied the model with excerpts that omitted some of the material I needed. A faster model would have received the same incomplete information.

I am extending the system to several servers. In [one experiment]({{ repo }}/blob/main/Lab%20Log/2026-12-10-hermes-delegation.md), DeepSeek assigned Qwen4 the task of identifying the command line tools available on my Mac. The record establishes that Qwen4 ran the command and returned its answer. I still need to compare the two approaches on a complete research task, including the time I spend verifying the answer.

I plan to use the assistant in developing [Benchtop Linux]({{ '/benchtop/' | relative_url }}). That work involves many of the tasks for which I built the server, including examining unfamiliar source code and interpreting the results of a test.

## Experimental record

[LLM Performance Engineering Notebook]({{ repo }}) · [Results by model]({{ repo }}/blob/main/Test%20Results/Models/README.md) · [Proposed comparison of model routing strategies]({{ repo }}/blob/main/Model%20Hosting/Agents/Model%20Routing.md) · [Methods and reproduction]({{ repo }}/blob/main/Test%20Results/REPRODUCE.md)
