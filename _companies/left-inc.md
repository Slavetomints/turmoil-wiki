---
title: Left Inc.
names: [left inc, left company, blue company, left factory]
pic: Left_factory@High
order: 1
facts: [["Buys", "Oil and gas, and petrol or water in [[campaigns:deeper-underground|Deeper Underground]]"], ["Where", "The left edge of every level"], ["Starting oil price", "${@prices.oil.base.0} to ${@prices.oil.base.1}"], ["Lowest price deal", "[[Left Inc. price deal]]"]]
go: [["Sell or store", "/calculators/sell-or-store/"]]
see: ["Right Inc.", "Oil price", "Gas bonus", "Company deal"]
---
Left Inc. is one of the two companies that buy what you dig up. It works exactly like [[Right Inc.]], but each gets its own random price in every level.

{% art scene-gas | Left Inc. fed with gas while a wagon carries oil | Gas piped to Left Inc. pushes its oil price up. %}

## Its oil price

The price starts from a random level between ${@prices.oil.base.0} and ${@prices.oil.base.1} and swings up and down in three waves. Selling oil never lowers it. The rest is on [[Oil price]].

## Pushing it up

Pipe [[Gas|gas]] to it with the [[Left link]] and the price climbs while the gas flows. See [[Gas bonus]].

A deal at the [[Saloon]] can keep the price from falling under a set amount for one level.
