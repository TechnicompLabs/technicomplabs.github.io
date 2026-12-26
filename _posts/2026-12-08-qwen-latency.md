---
title: Where the time went in a 64K prompt
topics: [systems]
excerpt: On my MacBook M2 Max, Qwen4 generated 48.5 tokens per second. An answer of 128 tokens still took nearly two minutes.
---
On my MacBook M2 Max I ran the Code (Python) benchmark with Qwen4-35B-A3B. I specified 128 output tokens for each request and increased the length of the prompt from 1,024 to 65,536 tokens.

{% include latency.html %}

At 64K, the first token arrived 111.7 seconds into a request that took 114.3 seconds. Once the answer started, the model generated 48.5 tokens per second. Even if I could have generated the rest of the answer instantaneously, I would have saved only 2.6 seconds.

At 1K, the first token arrived after 1.36 seconds and the entire request took 3.1 seconds. Under those conditions generation accounted for more than half of the elapsed time. The relative importance of the two measurements depends on how much material I supply and how long an answer I request.

The benchmark identified the model as `Qwen4-35B-A3B-oQ8e-mtp` and the engine setting as `Auto`. The output did not identify the engine selected or report the variation across runs. I cannot attribute all of the time before the first token to prompt processing alone.

[Single requests and batch results]({{ site.data.notebooks.inference.url }}/blob/main/Lab%20Log/2026-12-08-macbook-qwen4-35b-benchmark.md) · [Private AI]({{ '/research/private-ai/' | relative_url }})
