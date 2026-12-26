---
title: Laboratory facilities
permalink: /lab/
subtitle: A dedicated server and two mobile workstations support inference experiments. The electronics workshop houses the instruments and tools for hardware analysis, repair and restoration.
wide: true
---
<section class="photo-entry" id="galactus">
  <figure><a href="{{ '/assets/images/galactus-build.jpg' | relative_url }}"><img src="{{ '/assets/images/galactus-build.jpg' | relative_url }}" width="1200" height="900" alt="Galactus with all four V620s installed and the side of the case removed"></a><figcaption>Galactus during assembly. The four GPUs share a cooling duct.</figcaption></figure>
  <div>
    <p class="eyebrow">Inference server</p>
    <h2>Galactus</h2>
    <dl class="specs">
      <div><dt>Processor</dt><dd>AMD EPYC&nbsp;7713 (64 Zen&nbsp;3 cores, 128&nbsp;threads)</dd></div>
      <div><dt>Memory</dt><dd>2&nbsp;TB DDR4-2933 (8 × 256&nbsp;GB, 8&nbsp;channels)</dd></div>
      <div><dt>GPUs</dt><dd>4 × AMD Radeon PRO&nbsp;V620<br>32&nbsp;GB of VRAM per GPU (128&nbsp;GB total)</dd></div>
      <div><dt>NVMe</dt><dd>2 × 4&nbsp;TB SSDs, ZFS RAIDZ1 (4&nbsp;TB nominal)</dd></div>
      <div><dt>SATA</dt><dd>8 × 7.68&nbsp;TB SSDs, ZFS RAIDZ2 (46.08&nbsp;TB nominal)</dd></div>
      <div><dt>Host</dt><dd>Proxmox with Linux containers</dd></div>
    </dl>
    <p>Doubling system memory from 1 TB to 2 TB allowed larger models to remain in RAM. STREAM measured about 152 GB/s before the upgrade and 148–151 GB/s afterward.</p>
    <a href="{{ site.data.notebooks.inference.url }}/blob/main/Lab%20Log/2026-08-15-stream-rebaseline-2tb.md">Memory tests</a> · <a href="{{ '/research/infrastructure/' | relative_url }}">Storage and services</a> · <a href="{{ '/research/private-ai/' | relative_url }}">Inference</a>
  </div>
</section>
<section class="trail">
  <h2>Mobile workstations</h2>
  <p>On both laptops the CPU and GPU share memory. Allocating more of it to a model reduces the amount available to the other applications on the machine.</p>
  <div class="duo">
    <div><h3>SilverSurfer</h3><p>The HP ZBook Ultra G1a has a Ryzen AI Max+ PRO 395 and 128 GB of unified memory. It serves as a Benchtop test system and a platform for measuring local inference on battery power.</p><a href="{{ site.data.notebooks.inference.url }}/blob/main/Model%20Hosting/Machines/silversurfer/README.md">ZBook measurements</a></div>
    <div><h3>Magneto</h3><p>The 14-inch MacBook Pro has an M2 Max with 38 GPU cores and 64 GB of unified memory. Experiments on this machine measure inference on Apple silicon and test how an agent delegates work to another model.</p><a href="{{ site.data.notebooks.inference.url }}/blob/main/Model%20Hosting/Machines/magneto/README.md">MacBook measurements</a></div>
  </div>
</section>
<section class="photo-entry trail" id="electronics">
  <figure><img src="{{ '/assets/images/lab-overview.jpg' | relative_url }}" width="1600" height="1200" alt="Electronics workshop with bench instruments, component drawers, and rolling tool cabinets"></figure>
  <div>
    <h2>Electronics bench</h2>
    <p>The bench supports hardware hacking, repairs and the restoration of <a href="{{ '/collection/' | relative_url }}">computers and game consoles</a>. The same instruments help identify security vulnerabilities in hardware and firmware. Dr. Martin also uses the bench to reverse engineer hardware for clients.</p>
    <p>A programmable power supply and an oscilloscope share the bench with soldering and hot-air rework stations. The adjacent <a href="{{ '/assets/images/lab-bench-window.jpg' | relative_url }}">open test system</a> provides access to the motherboard for measurements while the computer runs.</p>
  </div>
</section>
<section class="photo-entry">
  <figure><img src="{{ '/assets/images/lab-staging-bench.jpg' | relative_url }}" width="1600" height="1200" alt="Staging bench with a CRT, flat-panel display, and several computers" loading="lazy"></figure>
  <div><h2>Staging and burn-in</h2><p>A second bench holds machines awaiting restoration or extended testing after repair. A KVM and network switches let several systems share the same console.</p><a class="text-link" href="{{ '/collection/' | relative_url }}">View the collection</a></div>
</section>
