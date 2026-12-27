---
layout: section
title: Site map
permalink: /sitemap/
about: "Every page on the wiki, by section."
---
{% for p in site.data.parts %}{% assign rows = site.data.lists[p.id] %}{% if rows.size > 0 %}<h2><a href="{{ p.url | relative_url }}">{{ p.name }}</a></h2><ul class="cols">{% for r in rows %}<li><a href="{{ r.url | relative_url }}">{{ r.title }}</a></li>{% endfor %}</ul>{% endif %}{% endfor %}
