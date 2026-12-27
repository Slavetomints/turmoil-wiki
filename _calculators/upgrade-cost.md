---
title: Upgrade cost
calc: cost
uses: [upgrades]
names: [upgrade price calculator, total cost]
order: 1
pic: spr_factory_building_0
form: |
  <label>Campaign<select name="camp"><option value="turmoil">Turmoil</option><option value="thio">The Heat Is On</option><option value="underground">Deeper Underground</option><option value="turmoil_mpmap">Multiplayer</option></select></label><fieldset><legend>Tick what you own and what you want</legend><div id="ticks"></div></fieldset>
see: ["Upgrade order planner", "Upgrade payback", "Factory", "Workshop", "Stable"]
---
## Formula

Add up the prices of everything ticked under Want, plus anything it needs first that you don't own. [[Expert mode]] has the same prices.

## Totals for each campaign

<div class="scroll"><table><thead><tr><th>Campaign</th><th class="n">Upgrades</th><th class="n">All of them</th></tr></thead><tbody>{% for c in site.data.game.campaigns.data %}{% assign n = 0 %}{% assign t = 0 %}{% for u in site.data.game.upgrades.data %}{% assign x = u.campaigns[c.key] %}{% if x %}{% assign n = n | plus: 1 %}{% assign t = t | plus: x.price %}{% endif %}{% endfor %}<tr><td>{{ c.name }}</td><td class="n">{{ n }}</td><td class="n">{{ t | usd }}</td></tr>{% endfor %}</tbody></table></div>
