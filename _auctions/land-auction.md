---
title: Land auction
names: [plot auction, land bidding, buying land]
pic: BG_auction_menu
order: 1
facts: [["First bid", "${@campaigns.turmoil.land_auction.BidStart}"], ["Goes first", "The poorest player"], ["Rivals", "3"]]
go: [["Land auction calculator", "/calculators/land-auction/"]]
see: ["Rival behaviour", "Winning land auctions", "Overbidder", "Big Spender"]
---
Every level starts with four players buying one plot each. Prices open at ${@campaigns.turmoil.land_auction.BidStart} and the player with the least money picks first.

## How it goes

1. On your turn, take a free plot or outbid someone on theirs.
2. If you get outbid you go again, so everyone always ends up with a plot.
3. The auction ends when all four have one.

You pay what your own plot cost you, never what you bid on a plot you lost.

## What each bid costs

Bids climb in fixed steps: ${@campaigns.turmoil.land_auction.BidIncrements.0} at a time at first, then ${@campaigns.turmoil.land_auction.BidIncrements.1}, then ${@campaigns.turmoil.land_auction.BidIncrements.2}.

<div class="scroll"><table><thead><tr><th>Bid</th>{% for p in site.data.game.prices.data.land %}<th class="n">{{ forloop.index }}</th>{% endfor %}</tr></thead><tbody><tr><th scope="row">Price</th>{% for p in site.data.game.prices.data.land %}<td class="n">{{ p | usd }}</td>{% endfor %}</tr></tbody></table></div>

## How rivals choose

They can't see under the ground either. A rival guesses from plots near it that have been dug already, takes off the price, and adds up to $1,000 of luck either way. A plot next to one that did well will be fought over.
