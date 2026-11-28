---
layout: default
title: Technicomp Labs
description: The independent, noncommercial computer science and engineering laboratory of Paul D. Martin. Research notebooks, open-source systems and a working collection of historical computers.
---
<section class="cover">
  <div class="wrap cover-grid">
    <div class="cover-intro">
      <p class="eyebrow">Computer science &amp; engineering</p>
      <h1>Independent research in computing.</h1>
      <p class="cover-lede">I’m Paul D. Martin. Technicomp Labs is my independent, noncommercial computing laboratory. I study how computing systems perform, develop open-source software, and restore historical computers.</p>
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
          <h3><a href="{{ '/research/#local-inference' | relative_url }}">Where does the time go during local inference?</a></h3>
          <p>On Galactus, four GPUs share the work of running a large language model. I use raw timings and changes to the scheduler to test what limits throughput.</p>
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
          <p>From the Apple II to PowerPC towers, the collection lets me restore earlier architectures and test what their hardware can do.</p>
          <a class="text-link" href="{{ '/collection/' | relative_url }}">Visit the collection</a>
        </article>
      </div>
    </div>
  </section>
  <section class="reading-strip" aria-labelledby="reading-title">
    <div><h2 id="reading-title">Publications &amp; artifacts</h2><p>Papers, technical reports, experimental notebooks, and the material behind the measurements.</p></div>
    <a class="text-link" href="{{ '/publications/' | relative_url }}">Browse publications and artifacts</a>
  </section>
</div>
