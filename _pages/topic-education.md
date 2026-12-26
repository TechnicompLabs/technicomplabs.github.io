---
title: "Education"
kicker: "Lab notes"
section: Lab Notes
subtitle: "Technology education, from childhood through adulthood."
permalink: /blog/topic/education/
topic: education
---
{% include topic-nav.html %}

{% assign topic_posts = site.posts | where_exp: "p", "p.topics contains page.topic" %}
{% include post-list.html posts=topic_posts empty="No lab notes have been indexed under this topic." %}
