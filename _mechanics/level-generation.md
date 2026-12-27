---
title: Level generation
names: [how levels are made, random levels, how much oil, plot numbers]
pic: Landauction_Paper
order: 9
see: ["Seeds", "Land auction", "Oil", "Gas"]
---
Each plot gets its oil before anyone bids, and plots next to each other get similar amounts. That's why the numbers on plots that have been dug are worth reading.

## What each area can have

<div class="scroll"><table><thead><tr><th>Area</th><th class="n">Oil</th><th class="n">Gas</th><th class="n">Water</th><th class="n">Rocks</th><th class="n">Magma</th></tr></thead><tbody>{% for a in site.data.game.areas.data %}{% if a.oil %}<tr><th scope="row"><a href="{{ '/areas/' | append: a.id | append: '/' | relative_url }}">{{ a.name }}</a></th><td class="n">{{ a.oil | range }}</td><td class="n">{% if a.gas[1] > 0 %}{{ a.gas | range }}{% endif %}</td><td class="n">{% if a.water[1] > 0 %}{{ a.water | range }}{% endif %}</td><td class="n">{% if a.rock[1] > 0 %}{{ a.rock | range }}{% endif %}</td><td class="n">{% if a.magma[1] > 0 %}{{ a.magma | range }}{% endif %}</td></tr>{% endif %}{% endfor %}</tbody></table></div>
