---
title: Laboratory facilities
permalink: /lab/
subtitle: The bench, instruments, and computing systems I use for hardware diagnosis, restoration, and performance measurement.
wide: true
---
<section class="photo-entry">
  <figure><img src="{{ '/assets/images/lab-overview.jpg' | relative_url }}" width="1600" height="1200" alt="Electronics workshop with bench instruments, component drawers, and rolling tool cabinets"></figure>
  <div><h2>Electronics bench</h2><p>A programmable supply and oscilloscope let me power a board and examine its behavior on the bench. Soldering and hot-air stations support component repair. An open test system beside the instruments keeps the motherboard accessible during diagnosis.</p></div>
</section>
<section class="photo-entry">
  <figure><img src="{{ '/assets/images/galactus-build.jpg' | relative_url }}" width="1200" height="900" alt="Galactus during assembly, with its four GPU cards and fan shrouds exposed" loading="lazy"></figure>
  <div><h2>Galactus</h2><p>This AMD EPYC 7713 server has eight DDR4 memory channels and four Radeon Pro V620 GPUs. Doubling its RAM from 1 TB in July to 2 TB in August let larger models fit. Sustained memory bandwidth barely changed. The corrected STREAM results were about 152 GB/s before the upgrade and 148–151 GB/s afterward.</p><a class="text-link" href="https://github.com/pauldmartinphd/llm-performance-engineering-notebook/blob/main/results/lab-notebook/2026-08-15-stream-rebaseline-2tb.md">Memory configuration and STREAM measurements</a></div>
</section>
<section class="photo-entry">
  <figure><img src="{{ '/assets/images/lab-staging-bench.jpg' | relative_url }}" width="1600" height="1200" alt="Staging bench with a CRT, flat-panel display, and several computers" loading="lazy"></figure>
  <div><h2>Staging and burn-in</h2><p>A second bench holds machines awaiting restoration or extended testing after repair. A KVM and network switches let several systems share the same console.</p><a class="text-link" href="{{ '/collection/' | relative_url }}">View the collection</a></div>
</section>
