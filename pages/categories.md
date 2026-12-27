---
layout: section
title: Categories
permalink: /categories/
about: "Every category on the wiki."
---
<ul class="cols">{% for c in site.data.categories %}<li><a href="{{ c.url | relative_url }}">{{ c.title }}</a> ({{ c.size }})</li>{% endfor %}</ul>
