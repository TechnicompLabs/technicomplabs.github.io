---
title: About Technicomp Labs
permalink: /about/
subtitle: I run Technicomp Labs as an independent, noncommercial laboratory for computer science research, education and preservation.
contents:
  - label: Discovery
    anchor: discovery
  - label: Education
    anchor: education
  - label: Preservation
    anchor: preservation
  - label: The experimental record
    anchor: the-experimental-record
  - label: Paul D. Martin, Ph.D.
    anchor: paul-d-martin
---
<h2 id="the-laboratory">An open laboratory</h2>

I have been an open source enthusiast for 25 years. The ability to examine and modify the software I use has influenced both the way I conduct research and the way I teach. I publish my [source code]({{ '/projects/' | relative_url }}), [lab notebooks]({{ '/notebooks/' | relative_url }}) and measurements so that others can examine my methods, repeat an experiment or pursue a question I left open.

## Discovery

*Advancing our understanding of computing.*

I built [Galactus]({{ '/lab/#galactus' | relative_url }}) to run a private AI assistant for my research and software projects. When I tried to improve its performance, I found that a change to the way llama.cpp scheduled work on four GPUs [improved prompt processing by 13.7%]({{ '/blog/2026/07/galactus-prefill/' | relative_url }}). The model generated its answer at the same rate as before. Measuring those operations separately allowed me to determine which part of a request the change affected.

## Education

*Sharing that understanding with others.*

In my [computer security course](https://pauldmartin.phd/teaching/) at Johns Hopkins, I use emulation and virtualization to give students systems they can examine and modify. One of the problems I consider in designing a laboratory exercise is how a student can tell whether a change had the intended effect.

For example, the installation profile for [Benchtop Linux]({{ '/benchtop/' | relative_url }}) describes how I intend to configure a workstation. To determine which settings took effect, I had to [examine the installed system after it booted]({{ '/blog/2026/12/benchtop-installation/' | relative_url }}). I have made the profile, diagnostic scripts and output available so that a reader can follow the comparison.

## Preservation

*Retaining the knowledge, software, protocols and machines that brought us here.*

I use the [electronics workshop]({{ '/lab/#electronics' | relative_url }}) to restore [historical computers and game consoles]({{ '/collection/' | relative_url }}). I am also interested in how the software and network protocols developed. A protocol specification describes how two machines are supposed to communicate. Running the original software gives me an opportunity to examine how its authors implemented the specification.

## The experimental record

I keep [research notebooks]({{ '/notebooks/' | relative_url }}) so that I can return to a project months later and determine how I configured the system and why. I retain the results of unsuccessful experiments for much the same reason. In the [lab notes]({{ '/blog/' | relative_url }}) I describe individual investigations in enough detail for my students and other readers to follow the work.

<h2 id="paul-d-martin">{{ site.author }}</h2>

<img class="portrait" src="{{ '/assets/images/bio-photo.jpg' | relative_url }}" alt="{{ site.author }}" width="446" height="446" loading="lazy">

I am Chief Scientist at Harbor Experts. I also teach programming and computer security as a Lecturer in the Department of Computer Science at Johns Hopkins University.

I earned my B.S., M.S.E. and Ph.D. in Computer Science at Johns Hopkins. My doctoral research with Aviel D. Rubin concerned medical device security and patient privacy.

[Professional biography](https://pauldmartin.phd/) · [Teaching](https://pauldmartin.phd/teaching/) · [Publications and patents](https://pauldmartin.phd/publications/)
