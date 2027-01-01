---
layout: program
section: Research
title: Artificial Intelligence
permalink: /research/artificial-intelligence/
subtitle: Technicomp Labs is developing a private assistant for research and software development. Running the models locally gives the researcher control over which documents and source code leave the laboratory.
image: /assets/images/galactus-build.jpg
projects:
  - /research/private-ai/
  - /benchtop/
records:
  - title: Results by model
    book: inference
    path: Test%20Results/Models/README.md
  - title: Qwen4 on the M2 Max
    book: inference
    path: Lab%20Log/2026-12-08-macbook-qwen4-35b-benchmark.md
  - title: Model routing experiments
    book: inference
    path: Model%20Hosting/Agents/Model%20Routing.md
  - title: Benchtop installation record
    book: benchtop
    path: Build%20Log/2026-12-04.md
---
## Inference performance

The first model tested on Galactus, Kimi K2.5, occupied 579 GiB. The server’s four graphics cards have a combined 128 GB of memory. Most of the model therefore had to remain in system memory. The early experiments examined how memory bandwidth and the division of work between the CPU and GPUs limited inference speed.

On a MacBook Pro with an M2 Max, Qwen4 took 114.3 seconds to answer a 65,536-token prompt. The first token appeared after 111.7 seconds. Improving generation speed alone could have saved at most 2.6 seconds.

## Model routing

A smaller model may be able to locate the records needed to answer a question. A larger model can then examine those records in detail. The benefit depends on how much time the smaller model saves and whether it omits anything the larger model needs.

In one experiment, DeepSeek delegated a task to Qwen4 on a Mac. In another, two models remained in memory on Galactus while the lab timed each one separately. The next comparison will measure the time required to complete the same research task with and without delegation.

## Evaluating an answer

One proposed test uses the Benchtop Linux installation records. The installer displayed UTC, but shortly after login GNOME selected US Eastern time. An explanation of the discrepancy requires identifying which component controlled the time zone at each stage.

In one trial the model will receive the complete records. In the other it will receive only the passages selected by a smaller model. The comparison will account for the time a researcher spends checking the explanation against the original records.
