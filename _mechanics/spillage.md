---
title: Spillage
names: [spill, spilling, overflow, fine, spill fine]
pic: scene-spill
order: 4
fields: [RigTimer]
facts: [["First spill", "${SpillageFineInitial}"], ["Each unit of oil", "${SpillageFinePerUnit}"], ["Warning", "{RigTimer} seconds"]]
see: ["Rig", "Rig Timer", "Spillage discount", "Valve", "Stopping spills"]
---
A [[Rig|rig]] holds {RigOilCapacity} oil. When it's nearly full it starts to shake, and {RigTimer} seconds later the oil shoots out. You lose the oil and pay a fine at the end of the level.

## The fine

The first spill in a level costs ${SpillageFineInitial}. After that you pay ${SpillageFinePerUnit} for every unit of oil you spill. In a level shorter than 12 months the first part is smaller: ${=SpillageFineInitial / 2:0} for six months.

Spilling 500 oil costs ${=SpillageFineInitial + SpillageFinePerUnit * 500:0}. Selling it would have made you around $400.

## Stopping one

- Close the [[Valve|valve]] under the rig for ${ElbowWrapPrice}.
- Buy a [[Wagon|wagon]] for ${WagonPrice}.
- [[Rig Timer]] gives you more time.

[[Lisa]] never pays a fine, and [[Barney]] sells you a [[Spillage discount|discount]].
