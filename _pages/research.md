---
title: Research Programs
permalink: /research/
wide: true
subtitle: Technicomp Labs uses modern and historical computers to study how hardware and software design affect performance, security and privacy.
description: Research at Technicomp Labs covers computer architecture, artificial intelligence, security, privacy and computing history, including performance testing on modern and historical hardware.
image: /assets/images/lab-bench-window.jpg
---
{% assign systems = site.data.notebooks.infrastructure %}
{% assign linux = site.data.notebooks.benchtop %}
{% assign inference = site.data.notebooks.inference %}
<div class="duo programs">
  <section id="computer-systems">
    <img src="{{ '/assets/images/lab-bench-window.jpg' | relative_url }}" alt="An open test system on the electronics bench" width="1600" height="1200">
    <h2 id="virtualization">Computer Systems and Architecture</h2>
    <p>The lab benchmarks workstations and servers to determine how processor architecture, memory configuration and operating system scheduling affect application performance. Giving an interactive application priority over a compiler may improve desktop responsiveness at the expense of a longer build. The Benchtop Linux test plan calls for measuring both effects.</p>
    <ul>
      <li><a href="{{ linux.url }}/blob/main/System%20Design/Performance/README.md">Workstation performance</a></li>
      <li><a href="{{ '/research/infrastructure/' | relative_url }}">Emulation and Virtualization</a></li>
    </ul>
  </section>
  <section id="artificial-intelligence">
    <img src="{{ '/assets/images/galactus-build.jpg' | relative_url }}" alt="Four Radeon PRO V620 graphics cards installed in Galactus" width="1200" height="900">
    <h2 id="local-inference">Artificial Intelligence</h2>
    <p>The lab is developing a private AI assistant for research and software development. Experiments on Galactus measure how the placement of a model in memory affects inference speed. To compare one large model with several specialized models, the lab plans to time complete research tasks, including the time a researcher spends verifying each result.</p>
    <ul>
      <li><a href="{{ '/research/private-ai/' | relative_url }}">Private AI</a></li>
      <li><a href="{{ inference.url }}{{ inference.links['Results by model'] }}">Results by model</a></li>
    </ul>
  </section>
  <section id="security">
    <img src="{{ '/assets/images/lab-overview.jpg' | relative_url }}" alt="Test instruments and rework equipment in the electronics workshop" width="1600" height="1200" loading="lazy">
    <h2>Computer Security and Privacy</h2>
    <p>To determine what information a device discloses and to whom, the lab examines its network traffic and reverse engineers its hardware and firmware.</p>
    <p id="technicomp-benchtop-linux-tcbl">Benchtop Linux grew out of a study of the time between publication of a security fix and its availability to users of a Linux distribution.</p>
    <ul>
      <li><a href="{{ '/lab/#electronics' | relative_url }}">Electronics workshop</a></li>
      <li><a href="{{ '/benchtop/#linux-release-engineering' | relative_url }}">Linux Release Engineering</a></li>
    </ul>
  </section>
  <section id="computing-history">
    <img src="{{ '/assets/images/collection-compact-macs.jpg' | relative_url }}" alt="Four compact Macintosh computers from the collection" width="1600" height="1200" loading="lazy">
    <h2 id="historical-systems">Computing History and Preservation</h2>
    <p>The lab restores computers to measure how applications performed on the fastest hardware available in their day. Those measurements provide a basis for evaluating the performance of replacement components and emulators.</p>
    <p>Connecting restored machines allows the lab to compare historical implementations of the same network protocol.</p>
    <ul>
      <li><a href="{{ '/collection/' | relative_url }}">Computing collection</a></li>
      <li><a href="{{ '/research/infrastructure/#historical-systems' | relative_url }}">Borg and RetroQEMU</a></li>
    </ul>
  </section>
</div>

<section class="trail methods" id="experimental-methods">
  <div>
    <h2>Experimental Methods and Reproducibility</h2>
    <a class="text-link" href="{{ '/notebooks/' | relative_url }}">Research notebooks <span aria-hidden="true">→</span></a>
  </div>
  <div>
    <p>Each notebook describes the system as it operates today. To repeat an earlier experiment, a researcher also needs the configuration at the time of the test. The dated logs document changes to the system and link to the <a href="{{ systems.url }}/blob/main/Test%20Results/Method.md">test procedures</a> and <a href="{{ systems.url }}{{ systems.links['Raw data'] }}">raw measurements</a>.</p>
    <p>For example, in a <a href="{{ systems.url }}/blob/main/Test%20Results/Memory%20Bandwidth.md">memory bandwidth test</a> on Galactus, the host and container results differed by less than 2%. In a separate test inside the container, changing which cores ran the same 16 threads reduced the STREAM Copy rate by 41.2%. Repeating the comparison requires knowing where those threads ran.</p>
  </div>
</section>
