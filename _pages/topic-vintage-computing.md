---
title: "Vintage computing"
kicker: "Lab notes"
section: Lab Notes
subtitle: "Restoring and upgrading vintage computers and game consoles, particularly high-end systems."
permalink: /blog/topic/vintage-computing/
topic: vintage-computing
---
{% include topic-nav.html %}

{% assign topic_posts = site.posts | where_exp: "p", "p.topics contains page.topic" %}
{% include post-list.html posts=topic_posts empty="No lab notes have been indexed under this topic." %}
