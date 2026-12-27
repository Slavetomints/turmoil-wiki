---
title: Petrol
pic: Left_Petrol_Company
names: [gasoline, fuel]
order: 4
facts: [["Made in", "[[Refinery]]"], ["Starting price", "${@prices.petrol.base.0} to ${@prices.petrol.base.1}"], ["Sold in", "[[campaigns:deeper-underground|Deeper Underground]]"]]
see: ["Refinery", "Oil price", "Company Switch Speed", "Refinery Efficiency"]
---
Refined oil. It sells for around three times as much as oil does.

## Is it worth refining

{RefineryOilConsumption@underground} oil makes {RefineryPetrolProduction@underground} petrol. At the lowest starting prices, that oil sells for ${=RefineryOilConsumption@underground * @prices.oil.base.0:0} as oil and ${=RefineryPetrolProduction@underground * @prices.petrol.base.0:0} as petrol.

With both steps of [[Refinery Efficiency]] the same oil brings in ${=up:refinery-efficiency-2.RefineryPetrolProduction * @prices.petrol.base.0:0}.

## Selling it

A company buys one product at a time. Click the sign on [[Left Inc.]] or [[Right Inc.]] to switch it, which takes {CompanyChangeProductTime@underground} seconds. Petrol has its own price that moves the same way the [[Oil price|oil price]] does.
