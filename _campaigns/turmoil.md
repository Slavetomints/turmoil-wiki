---
title: Turmoil
names: [base game, main campaign, classic]
pic: bkg_main_left
order: 1
kind: Campaign
facts: [["Levels", "{@campaigns.turmoil.levels}"], ["Starting money", "${@campaigns.turmoil.start_money}"], ["Money to dig with", "${@campaigns.turmoil.dig_money} a level"], ["Shares from", "Level {@campaigns.turmoil.shares.FirstLevel}"], ["Expert mode", "Yes"]]
see: ["Turmoil walkthrough", "Turmoil map", "Expert mode", "Winning the campaign"]
---
The campaign of the base game. You buy land, dig for oil, spend the profit in town, and buy shares until you hold more than half and become mayor.

{% include map.html camp="turmoil" alt="Map of the Turmoil campaign" text="Tap an area to open its page." %}

## Who you can play

[[Blanche]], [[Daisy]], [[Joshua]] or [[Ricardo]]. They all play the same. The three you leave are your rivals. In [[Expert mode]] it's [[Lisa]], [[Henry]], [[Larry]] or [[Jim Bob]].

## When the town opens

<div class="scroll"><table><thead><tr><th class="n">Level</th><th>Opens</th></tr></thead><tbody>{% for b in site.data.game.buildings.data %}{% if b.campaigns.turmoil %}<tr><td class="n">{{ b.campaigns.turmoil.level }}</td><td>{{ b.id | shop }}</td></tr>{% endif %}{% endfor %}</tbody></table></div>

## Shares

From level {@campaigns.turmoil.shares.FirstLevel} on, levels put some of the 100 [[Shares|shares]] up for [[Stock auction (Turmoil)|auction]]. More than 50 wins.
