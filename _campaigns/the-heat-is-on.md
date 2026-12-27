---
title: The Heat Is On
names: [heat is on, thio, magma dlc, first dlc, volcano dlc]
pic: bkg_mainstreet_dlc_left
order: 2
kind: DLC campaign
facts: [["Levels", "{@campaigns.the-heat-is-on.levels}"], ["Starting money", "${@campaigns.the-heat-is-on.start_money}"], ["Money to dig with", "${@campaigns.the-heat-is-on.dig_money} a level"], ["Players", "[[Isabelle]], [[Blanche]], [[Joshua]], [[Kai]]"], ["Expert mode", "Yes"]]
see: ["The Heat Is On map", "Magma", "Anthony's", "Taking the Heat"]
---
The first DLC. It adds [[Magma|magma]], nine treasures, and a town where almost everything is open from the start.

{% include map.html camp="thio" alt="Map of The Heat Is On" text="Tap an area to open its page." %}

## What's different

- You start with ten times the money, and the [[Factory]], [[Workshop]] and [[Stable]] are open at level 1.
- Both companies already have a gas link.
- [[Magma]] heats your pipes. That moves oil faster, makes gas grow and turns oil into gas.
- Every level hides a treasure. Get all nine for [[Anthony]].
- A company pays you cash to sell only to them. See [[Company deal]].
- The price goes up at the [[Stock auction (The Heat Is On)|stock auction]], not down.
- There are no [[Diamond|diamonds]].

## When the town opens

<div class="scroll"><table><thead><tr><th class="n">Level</th><th>Opens</th></tr></thead><tbody>{% for b in site.data.game.buildings.data %}{% if b.campaigns.thio %}<tr><td class="n">{{ b.campaigns.thio.level }}</td><td>{{ b.id | shop }}</td></tr>{% endif %}{% endfor %}</tbody></table></div>
