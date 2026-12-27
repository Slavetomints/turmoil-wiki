---
title: Deep Mode
ids: [deep-mode]
names: [deepmode, deep drilling, 1000 meters, balloon mode]
order: 15
see: ["Lady Boyd", "Ruby", "Water Powered Drill", "Truly, Madly, Deeply"]
---
No oil and no companies. You get ${@campaigns.deeper-underground.deep_mode.start_money} and one [[Rig|rig]], and dig as deep as the money lets you. For every 100 meters you reach you get ${DeepModeLayerReward@deep} more.

{% art scene-deep | A pipe running deep between rocks, water and oil | Water on the way down makes the rest of the way cheaper. %}

## Going deeper

- Drink from every [[Water|water]] pocket you can reach. With [[Water Powered Drill]] it makes digging cheaper.
- Save the water for [[Rock|rock]], that's where you spend the most.
- Send [[tools:mole|moles]] ahead to find water, and plan your route from pocket to pocket.
- Pick up every [[Ruby|ruby]] you see for ${DeepModeGemReward@deep}.
- Click the water gauge, or press E, to turn the water on and off.

## Goals

<div class="scroll"><table><thead><tr><th class="n">Level</th><th class="n">Depth</th><th>Reward</th><th class="n">Second depth</th><th>Reward</th></tr></thead><tbody>{% assign dm = site.data.game.campaigns.data | where: "id", "deeper-underground" | first %}{% for t in dm.deep_mode.targets %}<tr><td class="n">{{ dm.deep_mode.levels[forloop.index0] }}</td><td class="n">{{ t.PrimaryDepthTarget }} m</td><td>{% if t.PrimaryStockReward > 0 %}{{ t.PrimaryStockReward }} shares{% else %}{{ t.PrimaryMoneyReward | usd }}{% endif %}</td><td class="n">{% if t.SecondaryDepthTarget > 0 %}{{ t.SecondaryDepthTarget }} m{% endif %}</td><td>{% if t.SecondaryDepthTarget > 0 %}{{ t.SecondaryMoneyReward | usd }}{% endif %}</td></tr>{% endfor %}</tbody></table></div>

If more than one player reaches the depth, the [[Shares|shares]] are split between them.
