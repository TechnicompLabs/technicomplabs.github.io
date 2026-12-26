---
title: "Linux and virtualization"
kicker: "Lab notes"
section: Lab Notes
subtitle: "Benchtop Linux, virtual machines, containers and storage."
permalink: /blog/topic/open-source-infrastructure/
topic: open-source-infrastructure
---
{% include topic-nav.html %}

{% assign topic_posts = site.posts | where_exp: "p", "p.topics contains page.topic" %}
{% include post-list.html posts=topic_posts empty="No lab notes have been indexed under this topic." %}
