---
title: Underground market
names: [treasures marketplace, sell treasure, buy treasure, treasure market]
pic: bkg_collection
order: 10
facts: [["Where", "[[Anthony's]]"], ["Offers", "{@services.market_size} at a time"]]
see: ["Anthony's", "As Good As It Gets", "Mole Treasures"]
---
Buy the treasures you're missing, and sell the ones you have twice. Buying costs far more than selling pays, so dig up what you can.

<div class="scroll"><table><thead><tr><th>Treasure</th><th class="n">They pay you</th><th class="n">They ask</th></tr></thead><tbody>{% for t in site.data.game.treasures.data %}<tr><th scope="row"><a href="{{ '/treasures/' | append: t.id | append: '/' | relative_url }}">{{ t.name }}</a></th><td class="n">{{ t.you_sell[0] | round | usd }} to {{ t.you_sell[1] | round | usd }}</td><td class="n">{{ t.you_buy[0] | round | usd }} to {{ t.you_buy[1] | round | usd }}</td></tr>{% endfor %}</tbody></table></div>
