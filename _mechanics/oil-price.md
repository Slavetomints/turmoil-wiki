---
title: Oil price
names: [price, oil market, why does the oil price change]
order: 1
go: [["Sell or store", "/calculators/sell-or-store/"]]
facts: [["Starting level", "${@prices.oil.base.0} to ${@prices.oil.base.1}"], ["Swings", "Three waves"], ["Selling lowers it", "No"]]
pic: Right_factory@High
see: ["Gas bonus", "Left Inc.", "Right Inc.", "Company deal"]
---
Each company gets its own price at the start of a level: a random level between ${@prices.oil.base.0} and ${@prices.oil.base.1}, with three waves on top. How much you sell never changes it.

## The waves

Each wave lifts and drops the price by ${@prices.oil.wave.0} to ${@prices.oil.wave.1}, and takes {@prices.oil.period.0:0} to {@prices.oil.period.1:0} seconds to go up and down once. A 12 month level lasts {LevelDuration} seconds, so each wave comes around {=LevelDuration / @prices.oil.period.1:1} to {=LevelDuration / @prices.oil.period.0:1} times. When all three peak together the price is as high as it gets.

## An example

A company starts at $0.80 with waves of $0.10, $0.20 and $0.30. If they all peak at once it pays $1.40. If they all bottom out it pays $0.20.

## Petrol

[[Petrol]] works the same with bigger numbers: ${@prices.petrol.base.0} to ${@prices.petrol.base.1}, and waves of ${@prices.petrol.wave.0} to ${@prices.petrol.wave.1}.
