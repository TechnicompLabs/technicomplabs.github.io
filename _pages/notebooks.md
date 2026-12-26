---
title: Research notebooks
section: Notebooks
permalink: /notebooks/
subtitle: I keep a record of what I built, what I measured and why I changed the configuration. Each notebook also describes the system as I use it today.
wide: true
---
{% for entry in site.data.notebooks %}
  {% assign book = entry[1] %}
  <section class="notebook" id="{{ entry[0] }}">
    <div>
      <p class="eyebrow">{% if book.url %}Public notebook{% else %}In preparation{% endif %}</p>
      <h2>{{ book.title }}</h2>
      <p>{{ book.summary }}</p>
      {% if book.url %}
        <a class="text-link" href="{{ book.url }}">Open on GitHub <span aria-hidden="true">↗</span></a>
      {% endif %}
    </div>
    <div>
      {% if book.url and book.links %}
        <h3>In this notebook</h3>
        <ul class="directory">
          {% for link in book.links %}<li><a href="{{ book.url }}{{ link[1] }}">{{ link[0] }}</a></li>{% endfor %}
        </ul>
      {% elsif book.related %}
        <h3>Related work</h3>
        <p><a href="{{ book.related | relative_url }}">{{ book.related_title }}</a></p>
      {% endif %}
    </div>
  </section>
{% endfor %}

<section class="trail">
  <h2>Lab notes</h2>
  <p>I describe individual experiments in the lab notes and link them to the records in these notebooks.</p>
  <a class="text-link" href="{{ '/blog/' | relative_url }}">Browse the dated notes <span aria-hidden="true">→</span></a>
</section>
