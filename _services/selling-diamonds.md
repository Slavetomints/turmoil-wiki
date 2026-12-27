---
title: Selling diamonds
names: [sell diamond, diamond price]
pic: spr_hud_diamond_0
order: 9
facts: [["Buyer", "[[William]]"], ["Where", "[[Bank]]"], ["Lowest offer", "${@services.diamonds.min.0}"], ["Highest offer", "${@services.diamonds.max.2}"]]
see: ["Diamond", "Anthony", "Mole Diamonds"]
---
[[William]] makes one offer for [[Diamond|diamonds]] each level. Say no and he has a new one next level.

## What he pays

Each offer comes from one of these three ranges.

<div class="scroll"><table><thead><tr><th class="n">From</th><th class="n">To</th></tr></thead><tbody>{% assign d = site.data.game.services.data.diamonds %}{% for m in d.min %}<tr><td class="n">{{ m | usd }}</td><td class="n">{{ d.max[forloop.index0] | usd }}</td></tr>{% endfor %}</tbody></table></div>

Sell when he offers more than ${@services.diamonds.max.1}. That only happens in the best range. Keep one diamond for [[Anthony]] at the start of the next area.
