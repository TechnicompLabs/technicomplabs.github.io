---
title: "Systems"
kicker: "Lab notes"
section: Lab Notes
subtitle: "Experiments in system performance and virtualization."
permalink: /blog/topic/systems/
topic: systems
---
{% include topic-nav.html %}

{% assign topic_posts = site.posts | where_exp: "p", "p.topics contains page.topic" %}
{% include post-list.html posts=topic_posts empty="No lab notes have been indexed under this topic." %}
