---
layout: default
title: Technicomp Labs
description: Paul D. Martin’s independent, noncommercial computing laboratory.
---
<section class="cover">
  <div class="wrap cover-grid">
    <div class="cover-intro">
      <p class="eyebrow">Computer science &amp; engineering</p>
      <h1>Independent research in computing.</h1>
      <p class="cover-lede">I’m Paul D. Martin. At Technicomp Labs I study how software performs on real hardware. I also use the workshop to restore historical computers.</p>
      <a class="button" href="{{ '/research/' | relative_url }}">Explore the research</a>
    </div>
    <figure class="cover-figure">
      <img src="{{ '/assets/images/lab-bench-window.jpg' | relative_url }}" width="1600" height="1200" alt="Apple IIe and an open test system on adjacent workbenches beneath a window" fetchpriority="high">
      <figcaption><span>The electronics bench</span><a href="{{ '/lab/' | relative_url }}">Inside the lab</a></figcaption>
    </figure>
  </div>
</section>

<div class="wrap home-body">
  <section class="work-section" aria-labelledby="work-title">
    <div class="section-line"><h2 id="work-title">Selected work</h2></div>
    <div class="work-grid">
      <article class="lead-story">
        <img src="{{ '/assets/images/galactus-build.jpg' | relative_url }}" width="1200" height="900" alt="Four Radeon Pro accelerators installed side by side inside Galactus">
        <div>
          <p class="eyebrow">Performance engineering</p>
          <h3><a href="{{ '/research/#local-inference' | relative_url }}">Faster prompt processing on Galactus</a></h3>
          <p>GLM-5.2 read an 8,192-token prompt 13.7% faster after I spread the work across four GPUs and removed a scheduler wait.</p>
          <a class="text-link" href="{{ '/research/#local-inference' | relative_url }}">Read the investigation</a>
        </div>
      </article>
      <div class="side-stories">
        <article>
          <p class="eyebrow">Operating systems</p>
          <h3><a href="{{ '/benchtop/' | relative_url }}">Benchtop Linux</a></h3>
          <p>A Tumbleweed workstation that boots into a new snapshot after each system update. Applications and additional command-line tools live in the user’s account.</p>
          <a class="text-link" href="{{ '/benchtop/' | relative_url }}">Explore the project</a>
        </article>
        <article>
          <p class="eyebrow">Computing history</p>
          <h3><a href="{{ '/collection/' | relative_url }}">The working collection</a></h3>
          <p>I restore machines from the Apple II to PowerPC towers and test upgrades on the original hardware.</p>
          <a class="text-link" href="{{ '/collection/' | relative_url }}">Visit the collection</a>
        </article>
      </div>
    </div>
  </section>
  <section class="reading-strip" aria-labelledby="reading-title">
    <div><h2 id="reading-title">Publications and notebooks</h2><p>My notebooks include the Galactus benchmarks and the Benchtop Linux build log.</p></div>
    <a class="text-link" href="{{ '/publications/' | relative_url }}">Browse publications and notebooks</a>
  </section>
</div>
