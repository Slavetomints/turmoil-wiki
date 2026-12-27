---
title: Rig
pic: rig
names: [oil rig, derrick, tower, drill]
order: 1
fields: [RigTimer, RigDrillPrice, RigSpeedPrice, PipeDrillSpeed]
facts: [["Price", "${RigPrice}"], ["Holds", "{RigOilCapacity} oil"], ["Spills after", "{RigTimer} seconds full"], ["Drills through rock", "With [[Rig Drill]]"]]
see: ["Pipe", "Wagon", "Spillage", "Silo"]
---
A rig stands on the grass and pulls up whatever its pipes reach. Oil waits in the rig until a [[Wagon|wagon]] takes it.

{% art scene-rig | Two rigs with pipes down to oil | One rig straight above its oil, and one that had to bend. %}

## When it overflows

A rig holds {RigOilCapacity} oil. With less than {RigRequiredFreeSpace} room left, it starts to shake and a timer runs. After {RigTimer} seconds it spills. Empty it below that line in time and the timer goes back to zero.

[[Rig Timer]] stretches the wait to {up:rig-timer-3.RigTimer} seconds. A closed [[Valve|valve]] stops the oil altogether. What a spill costs is on [[Spillage]].

## Rigs in Deep Mode

[[Deep Mode]] gives you one rig, already placed.
