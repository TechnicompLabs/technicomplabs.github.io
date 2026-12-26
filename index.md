---
layout: default
title: Technicomp Labs
description: An open laboratory for computer science led by Paul D. Martin, Ph.D. Explore research notebooks, open source software, teaching and the history of computing.
image: /assets/images/galactus-build.jpg
---
<section class="cover">
  <div class="wrap cover-grid">
    <div class="cover-intro">
      <p class="eyebrow"><span><a href="{{ '/about/#discovery' | relative_url }}">Discovery</a> · <a href="{{ '/about/#education' | relative_url }}">Education</a> · <a href="{{ '/about/#preservation' | relative_url }}">Preservation</a></span></p>
      <h1>{{ site.tagline | replace: ' for ', '<br>for ' }}</h1>
      <p class="cover-lede">Technicomp Labs builds new computer systems and restores older ones to study how hardware, software and network protocols work together. The lab publishes its source code, measurements and notebooks so students and other researchers can repeat the experiments.</p>
      <p class="signature"><span>Led by <a href="{{ '/about/#paul-d-martin' | relative_url }}">{{ site.author }}</a></span></p>
      <div class="actions">
        <a class="button" href="{{ '/research/' | relative_url }}">Explore the research <span aria-hidden="true">→</span></a>
        <a href="{{ '/about/' | relative_url }}">About the lab</a>
      </div>
    </div>
    <figure class="cover-figure">
      <img src="{{ '/assets/images/galactus-build.jpg' | relative_url }}" width="1200" height="900" alt="Four Radeon Pro V620s and the cooling fans inside Galactus during assembly" fetchpriority="high">
      <figcaption><a href="{{ '/lab/#galactus' | relative_url }}"><span>Galactus</span> Inference server <b aria-hidden="true">↗</b></a></figcaption>
    </figure>
  </div>
</section>

<div class="wrap home-body">
  <section aria-labelledby="work-title">
    <div class="section-line"><h2 id="work-title">Current work</h2><a href="{{ '/notebooks/' | relative_url }}">All notebooks <span aria-hidden="true">→</span></a></div>
    {% include work.html %}
  </section>

  <section id="reading-title" class="recent" aria-labelledby="notes-title">
    <div class="section-line"><h2 id="notes-title">Lab notes</h2><a href="{{ '/blog/' | relative_url }}">All notes <span aria-hidden="true">→</span></a></div>
    <div class="recent-grid">
      {% assign latest = site.posts | where_exp: "post", "post.url != '/blog/2026/12/qwen-latency/'" | slice: 0, 4 %}
      {% include post-list.html posts=latest %}
      <div class="result">
        <p class="eyebrow">Performance measurement</p>
        <h3>Waiting for the first token</h3>
        <p>On a MacBook Pro with an M2 Max, Qwen4 took 114.3 seconds to answer a 64K prompt. Only 2.6 seconds elapsed after the first token appeared.</p>
        {% include latency.html %}
        <a class="text-link" href="{{ '/blog/2026/12/qwen-latency/' | relative_url }}">Read the experiment <span aria-hidden="true">→</span></a>
      </div>
    </div>
  </section>

  <section class="visit" aria-labelledby="visit-title">
    <div class="section-line"><h2 id="visit-title">Inside the laboratory</h2></div>
    <div class="duo">
      <a href="{{ '/lab/' | relative_url }}"><img src="{{ '/assets/images/lab-overview.jpg' | relative_url }}" alt="Electronics workbench and test instruments" loading="lazy" width="1600" height="1200"><h3>Equipment and facilities <span aria-hidden="true">→</span></h3></a>
      <a href="{{ '/collection/' | relative_url }}"><img src="{{ '/assets/images/collection-compact-macs.jpg' | relative_url }}" alt="Compact Macs and iMacs in the collection" loading="lazy" width="1600" height="1200"><h3>Historical computing <span aria-hidden="true">→</span></h3></a>
    </div>
  </section>
</div>
