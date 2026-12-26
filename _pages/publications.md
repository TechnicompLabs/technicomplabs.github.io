---
title: Publications
permalink: /publications/
subtitle: Selected papers, my doctoral dissertation and reports from Technicomp Labs.
contents:
  - label: Selected publications
    anchor: selected-publications
  - label: Laboratory reports
    anchor: laboratory-reports
---
## Selected publications

### Applications of Secure Location Sensing in Healthcare

Paul D. Martin, Michael Rushanan, Thomas Tantillo, Christoph U. Lehmann, and Aviel D. Rubin. *ACM Conference on Bioinformatics, Computational Biology, and Health Informatics*, 2016, pp. 58–67. My affiliation on this paper was Harbor Labs.

[Publisher record](https://doi.org/10.1145/2975167.2975173) · [Beacon+ project](https://pauldmartin.phd/portfolio/beacon-plus/)

### Securing Medical Devices and Protecting Patient Privacy in the Technological Age of Healthcare

Paul D. Martin. Ph.D. dissertation, Department of Computer Science, Johns Hopkins University, 2016.

[Dissertation (PDF)](https://jscholarship.library.jhu.edu/bitstream/1774.2/39692/1/MARTIN-DISSERTATION-2016.pdf) · [Johns Hopkins seminar](https://www.cs.jhu.edu/seminars/2016/spring/february12/paul-martin/)

### Classifying Network Protocol Implementation Versions: An OpenSSL Case Study

Paul D. Martin, Michael Rushanan, Stephen Checkoway, Matthew Green, and Aviel D. Rubin. Technical Report 13-01, Johns Hopkins University, December 2013.

[Paper and citation](https://checkoway.net/papers/classifying2013/)

[Full publication list](https://pauldmartin.phd/publications/)

<section id="research-notebooks" class="trail">
  <h2 id="laboratory-reports">Laboratory reports</h2>
  <p>I publish individual experiments as <a href="{{ '/blog/' | relative_url }}">lab notes</a>. The <a href="{{ '/notebooks/' | relative_url }}">research notebooks</a> contain the configuration, procedures, test results and raw data.</p>
  {% assign reports = site.posts | slice: 0, 3 %}
  {% include post-list.html posts=reports %}
  <a class="text-link" href="{{ '/blog/' | relative_url }}">All lab notes <span aria-hidden="true">→</span></a>
</section>
