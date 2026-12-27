---
title: Oil flow
names: [flow, pipe speed, how fast oil flows, bottleneck, bottlenecks]
pic: spr_invention_pipe_3_0
order: 3
fields: [PipeOilTransfer, PipeGasTransfer]
facts: [["Narrow pipe", "{PipeOilTransfer} oil a second"], ["Medium pipe", "{up:pipe-width-2.PipeOilTransfer}"], ["Wide pipe", "{up:pipe-width-3.PipeOilTransfer}"]]
go: [["Flow calculator", "/calculators/flow/"]]
see: ["Pipe", "Pipe Width", "Conductivity", "Rig"]
---
Oil moves up as fast as the narrowest [[Pipe|pipe]] on its way to the [[Rig|rig]].

{% art scene-pipes | A narrow and a wide network | One wide pipe carries as much as several narrow ones. %}

## Finding what slows it down

Look at the oil in the pipes. Gaps in it mean that pipe could carry more. A pipe that is always full is the one to widen.

## Making it faster

- Widen pipes from the rig down, with [[Pipe Width]].
- Push [[Gas|gas]] into the oil. It moves much faster, so have wagons ready.
- Heat the pipes with [[Magma|magma]] and [[Conductivity]].

## An example

A rig holds {RigOilCapacity} oil. One narrow pipe fills it in {=RigOilCapacity / PipeOilTransfer:0} seconds, one wide pipe in {=RigOilCapacity / up:pipe-width-3.PipeOilTransfer:0}.
