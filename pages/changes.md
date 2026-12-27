---
layout: section
title: Recent changes
permalink: /changes/
about: "The latest changes to the wiki."
---
{% if site.data.changes.size == 0 %}<p>No changes yet.</p>{% else %}{% for c in site.data.changes %}<h2>{{ c.text | escape }}</h2><p>{{ c.date | day }}</p><ul class="cols">{% for p in c.pages %}<li><a href="{{ p.url | relative_url }}">{{ p.title }}</a></li>{% endfor %}</ul>{% endfor %}{% endif %}
