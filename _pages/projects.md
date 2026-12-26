---
title: Software
permalink: /projects/
subtitle: Technicomp Labs develops Benchtop Linux and publishes the software used in the lab’s experiments.
wide: true
---
<section class="photo-entry" id="technicomp-benchtop-linux">
  <figure><a href="{{ '/benchtop/' | relative_url }}"><img src="{{ '/assets/images/tc-benchtop-board.png' | relative_url }}" width="3840" height="2400" alt="Benchtop Linux default desktop background"></a></figure>
  <div>
    <p class="eyebrow">Operating system · Public alpha</p>
    <h2>Technicomp Benchtop Linux</h2>
    <p>The x86-64 alpha runs on workstations at Technicomp Labs. It uses GNOME on Wayland and combines packages from openSUSE Tumbleweed with packages built for Benchtop.</p>
    <a class="text-link" href="{{ '/benchtop/' | relative_url }}">Workstation design and installation <span aria-hidden="true">→</span></a>
  </div>
</section>

{% assign apps = site.pages | where: 'software_type', 'application' | sort: 'title' %}
{% if apps.size > 0 %}
<section class="trail" id="applications">
  <h2>Applications</h2>
  {% for app in apps %}<article><h3><a href="{{ app.url | relative_url }}">{{ app.title }}</a></h3><p>{{ app.subtitle }}</p></article>{% endfor %}
</section>
{% endif %}

<section class="trail" id="benchtop-packages">
  <h2>Benchtop packages</h2>
  <div class="package-list">
    <div><h3><a href="https://github.com/TechnicompLabs/benchtop-installer">Agama installer</a></h3><p>The product definition and installation profile specify the repositories, package selection and disk layout.</p></div>
    <div><h3><a href="https://github.com/TechnicompLabs/benchtop-patterns">Package patterns</a></h3><p>Agama uses these patterns to install the required workstation packages and offer optional packages for system administration and language support.</p></div>
    <div><h3><a href="https://github.com/TechnicompLabs/benchtop-settings">System settings</a></h3><p>The settings package installs configuration files, hardware rules, repository information and the per-user Homebrew installer.</p></div>
    <div><h3><a href="https://github.com/TechnicompLabs/benchtop-scheduler">Focus Priority</a></h3><p>The GNOME Shell extension tells System76 Scheduler which application has keyboard focus so that it can adjust scheduling priorities.</p></div>
    <div><h3><a href="https://github.com/TechnicompLabs/benchtop-themes">Desktop themes</a></h3><p>The package includes GTK and Qt themes, fonts and a GNOME extension that tracks changes between light and dark mode.</p></div>
    <div><h3><a href="https://github.com/TechnicompLabs/benchtop-branding">Distribution artwork</a></h3><p>The package supplies the backgrounds, logos and installer boot menu. The <a href="{{ '/assets/images/COPYING.artwork.txt' | relative_url }}">artwork license</a> also covers the background shown above.</p></div>
  </div>
</section>

<section class="trail" id="llamacpp-scheduler-experiments">
  <div class="prose" markdown="1">
## Inference experiments

The llama.cpp [scheduler patches]({{ site.data.notebooks.inference.url }}/tree/main/Test%20Results/patches) change when the system transfers data from main memory to the four GPUs on Galactus. The [experiment scripts]({{ site.data.notebooks.inference.url }}/tree/main/Test%20Results/experiments) and [measurements]({{ '/blog/2026/07/galactus-prefill/' | relative_url }}) document the effect on prompt processing and token generation.

In October, Dr. Martin [withdrew the performance announcement for llamda]({{ site.data.notebooks.inference.url }}/blob/main/Lab%20Log/2026-10-29-llamda-experimental-fork-retrospective.md), his experimental fork of llama.cpp for AMD GPUs. When he repeated the comparison with both builds identified by revision, the fork and upstream llama.cpp achieved nearly identical throughput.
  </div>
</section>
