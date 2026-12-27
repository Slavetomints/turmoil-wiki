---
title: Refinery overheating
names: [overheat, refinery explodes, refinery broken, repair refinery]
pic: refinery
order: 14
fields: [RefineryOverheatTimer]
facts: [["Time to switch off", "{RefineryOverheatTimer@underground} seconds"], ["Repair", "${RefineryRepairCost@underground}"]]
see: ["Refinery", "Water", "Refinery Durability"]
---
A [[Refinery|refinery]] that runs out of [[Water|water]] starts to overheat. After {RefineryOverheatTimer@underground} seconds it breaks, and a repair costs ${RefineryRepairCost@underground}.

## Stopping it

Switch it off before the time is up. That costs nothing. Then get more water to it and switch it back on.

A full tank of water lasts {=RefineryWaterStorage@underground / RefineryWaterConsumption@underground:0} seconds. With the [[Refinery Booster|booster]] it goes a lot faster.
