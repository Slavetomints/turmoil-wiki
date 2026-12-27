---
title: Gas bonus
names: [boost oil price, gas boost, raise oil price, price boost]
pic: SingleGame_Gas_Slider_Button
order: 2
facts: [["Full effect at", "{CompanyGasSellFactor} gas a second"], ["Highest price", "No limit"]]
go: [["Sell or store", "/calculators/sell-or-store/"]]
see: ["Gas", "Left link", "Right link", "Oil price", "Tree Fiddy"]
---
Pipe [[Gas|gas]] to a company and the price it pays climbs for as long as the gas flows. When it stops, the extra goes away again.

{% art scene-gas | Gas flowing to Left Inc. | Only the company that gets the gas pays more. %}

## How fast it climbs

This is with {CompanyGasSellFactor} gas a second. The higher the price already is, the slower it goes. Twice the gas adds another full step.

<div class="scroll"><table><thead><tr><th class="n">Price now</th><th class="n">Goes up each second</th></tr></thead><tbody>{% assign at = site.data.game.raw_level.data | where: "field", "CompanyMaxGasPriceChangeThreshold" | first %}{% assign up = site.data.game.raw_level.data | where: "field", "CompanyMaxGasPriceChange" | first %}{% for t in at.turmoil %}<tr><td class="n">{% if forloop.first %}Any{% else %}{{ t | times: 1.0 | usd }} or more{% endif %}</td><td class="n">${{ up.turmoil[forloop.index0] }}</td></tr>{% endfor %}</tbody></table></div>

## How fast it falls

Without gas, the extra drops by this much. It never falls below the normal [[Oil price|price]].

<div class="scroll"><table><thead><tr><th class="n">Price now</th><th class="n">Goes down each second</th></tr></thead><tbody>{% assign at = site.data.game.raw_level.data | where: "field", "CompanyMinGasPriceChangeThreshold" | first %}{% assign dn = site.data.game.raw_level.data | where: "field", "CompanyMinGasPriceChange" | first %}{% for t in at.turmoil %}<tr><td class="n">{% if forloop.first %}Any{% else %}{{ t | times: 1.0 | usd }} or more{% endif %}</td><td class="n">${{ dn.turmoil[forloop.index0] | abs }}</td></tr>{% endfor %}</tbody></table></div>

With less than half of the full amount, the price falls even while gas is coming in.

## Getting the most out of it

1. Store as much [[Oil|oil]] as you can first.
2. Connect several gas pockets to one company, with the [[Joint|joints]] closed.
3. Open them all at once.
4. Send all your wagons to that company when the price stops climbing.
