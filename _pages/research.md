---
title: Research Programs
permalink: /research/
wide: true
subtitle: Technicomp Labs uses modern and historical computers to study how hardware and software design affect performance, security and privacy.
description: Research at Technicomp Labs covers computer architecture, artificial intelligence, security, privacy and computing history, including performance testing on modern and historical hardware.
image: /assets/images/lab-bench-window.jpg
programs:
  - id: computer-systems
    url: /research/computer-systems/
    anchor: virtualization
    alt: An open test system on the electronics bench
    width: 1600
    height: 1200
    summary: The lab measures how workstations and servers perform under load. Experiments examine processor architecture, memory bandwidth, operating system scheduling and virtualization.
  - id: artificial-intelligence
    url: /research/artificial-intelligence/
    anchor: local-inference
    alt: Four Radeon PRO V620 graphics cards installed in Galactus
    width: 1200
    height: 900
    summary: The lab is developing a private AI assistant for research and software development. Current work examines inference performance and the division of a task among specialized models.
  - id: security
    url: /research/security/
    anchor: technicomp-benchtop-linux-tcbl
    alt: Test instruments and rework equipment in the electronics workshop
    width: 1600
    height: 1200
    summary: The lab studies device privacy, applied cryptography and the delivery of security updates. This work includes reverse engineering hardware and firmware to determine how devices handle sensitive information.
  - id: computing-history
    url: /research/computing-history/
    anchor: historical-systems
    alt: Four compact Macintosh computers from the collection
    width: 1600
    height: 1200
    summary: Restored computers provide a reference for measuring application performance on historical architectures, evaluating emulators and comparing implementations of network protocols.
---
{% assign programs = site.pages | where: "layout", "program" %}
<div class="duo programs">
  {% for item in page.programs %}
    {% assign program = programs | where: "url", item.url | first %}
    <section id="{{ item.id }}">
      <a class="program-link" href="{{ program.url | relative_url }}" aria-labelledby="{{ item.anchor }}">
        <img src="{{ program.image | relative_url }}" alt="{{ item.alt }}" width="{{ item.width }}" height="{{ item.height }}"{% if forloop.index > 2 %} loading="lazy"{% endif %}>
        <h2 id="{{ item.anchor }}">{{ program.title }} <span aria-hidden="true">→</span></h2>
      </a>
      <p>{{ item.summary }}</p>
    </section>
  {% endfor %}
</div>

<section class="trail methods" id="experimental-methods">
  <div>
    <h2>Experimental Methods and Reproducibility</h2>
    <a class="text-link" href="{{ '/notebooks/' | relative_url }}">Research notebooks <span aria-hidden="true">→</span></a>
  </div>
  <p>Each notebook describes the system as it operates today. To repeat an earlier experiment, a researcher also needs the configuration at the time of the test. The notebooks preserve the test procedures and measurements alongside a dated record of changes to the hardware and software.</p>
</section>
