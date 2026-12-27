---
title: Refinery
pic: refinery
names: [petrol refinery, refine oil]
order: 4
fields: [SiloConversionPrice, RefineryPetrolProduction, RefineryOverheatTimer, RefineryBoostProductionMultiplier]
facts: [["Found in", "[[campaigns:deeper-underground|Deeper Underground]]"], ["Price", "${up:refinery.SiloConversionPrice}, plus the silo"], ["Uses each second", "{RefineryOilConsumption@underground} oil and {RefineryWaterConsumption@underground} water"], ["Makes each second", "{RefineryPetrolProduction@underground} petrol"], ["Repair", "${RefineryRepairCost@underground}"]]
see: ["Petrol", "Water", "Refinery overheating", "Refinery (upgrade)"]
---
Turns [[Oil|oil]] into [[Petrol|petrol]], with [[Water|water]] to keep it cool. You make one by converting a [[Silo|silo]].

{% art scene-water | A refinery with a water pipe and oil nearby | Water comes in by pipe, oil by wagon. %}

## Running one

1. Build a silo and convert it. If it holds too much oil, take some out first.
2. Connect a pipe with water to it.
3. Let wagons bring oil. Wagons with no company to go to do this themselves.
4. Click the refinery to switch it on.

It holds {RefineryOilStorage@underground} oil, {RefineryWaterStorage@underground} water and {RefineryPetrolStorage@underground} petrol. A refinery can't be used to dig.

## What the smoke means

- Grey: it is making petrol.
- White: water is boiling away and no petrol comes out. Either the oil has run out or the petrol tank is full. Switch it off or fix that.
- Overheating: it is out of water. You have {RefineryOverheatTimer@underground} seconds to switch it off.
