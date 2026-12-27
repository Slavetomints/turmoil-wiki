---
title: Pipe
pic: spr_invention_pipe_3_0
names: [pipes, pipeline, digging]
order: 5
fields: [PipeOilTransfer, PipeGasTransfer, PipeDrillSpeed, PipeFogUncoverRange, DrillWaterCostMultiplier]
facts: [["Price", "${PipeUnitPrice} per unit of length"], ["Oil", "{PipeOilTransfer} a second"], ["Gas", "{PipeGasTransfer} a second"], ["Widest", "{up:pipe-width-3.PipeOilTransfer} oil a second"]]
go: [["Flow calculator", "/calculators/flow/"]]
see: ["Joint", "Pipe Width", "Oil flow", "Rock"]
---
Pipes carry [[Oil|oil]], [[Gas|gas]] and [[Water|water]] up to a [[Rig|rig]]. Drag down from a rig or a [[Joint|joint]] to dig one.

{% art scene-pipes | Narrow pipes on the left and wide pipes on the right | One narrow network and one wide one. %}

## Placing them

A pipe only has to touch a pocket. All the oil in it comes up through that one connection, so there is no need to reach the bottom.

Longer pipes cost more to dig and more to widen. A straight line down is cheapest.

## Widening

With [[Pipe Width]], click a pipe to make it wider. Each step costs the same as digging the pipe did. The narrowest piece on the way up sets the speed, so start at the rig.
