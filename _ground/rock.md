---
title: Rock
pic: SingleGame_Stone_Slider_Button
names: [rocks, stone]
order: 5
fields: [RigDrillPrice, DrillWaterRockCostMultiplier]
facts: [["Found in", "Every area except [[Fertile Lands]]"], ["Drill it with", "[[Rig Drill]]"]]
see: ["Hard rock", "Rig Drill", "Dynamite", "Pipe"]
---
Stops pipes. Dig around it, or put a drill on the rig.

{% art scene-rock | Rock on the left, hard rock on the right | Pipes going around rock and hard rock. %}

## Around or through

A detour costs ${PipeUnitPrice} for each extra unit of pipe, and ${ElbowPrice} for each joint. A drill costs ${up:rig-drill.RigDrillPrice} for that rig. For a single rock the detour is usually cheaper.

## In Deeper Underground

Every rig drills rock there without an upgrade, but each unit of pipe through rock costs ${RockDrillingCost@underground} and digs at half speed. [[Water Powered Drill]] and [[Dynamite|dynamite]] both bring that down.
