---
title: Deeper Underground
names: [underground dlc, second dlc, petrol dlc, water dlc]
pic: bkg_mainstreet_underground_left
order: 3
kind: DLC campaign
facts: [["Levels", "{@campaigns.deeper-underground.levels}"], ["Starting money", "${@campaigns.deeper-underground.start_money}"], ["Money to dig with", "${@campaigns.deeper-underground.dig_money} a level"], ["Players", "[[Daisy]], [[Ricardo]], [[Mabel]], [[Thorpe]]"], ["Expert mode", "Yes"]]
see: ["Deeper Underground map", "Deep Mode", "Petrol", "Refinery"]
---
The second DLC. It adds [[Water|water]], [[Petrol|petrol]], [[Dynamite|dynamite]] and [[Deep Mode]].

{% include map.html camp="underground" alt="Map of Deeper Underground" text="Tap an area to open its page." %}

## What's different

- A [[Refinery|refinery]] turns oil into petrol, which sells for about three times as much.
- Every rig drills [[Rock|rock]] without an upgrade. [[Hard rock]] needs dynamite.
- Opening and closing a [[Joint|joint]] is free.
- There is no gas.
- Shares are sold with one secret bid, and you can win some in [[Deep Mode]].

## When the town opens

<div class="scroll"><table><thead><tr><th class="n">Level</th><th>Opens</th></tr></thead><tbody>{% for b in site.data.game.buildings.data %}{% if b.campaigns.underground %}<tr><td class="n">{{ b.campaigns.underground.level }}</td><td>{{ b.id | shop }}</td></tr>{% endif %}{% endfor %}</tbody></table></div>
