---
title: Wagon
pic: Horse_Wagon_Normal
names: [wagons, horse, horse wagon, cart]
order: 12
fields: [WagonOilStorage, WagonTransfer, WagonMaxSpeed, WagonHerd, WagonUpgradePrice]
facts: [["Price", "${WagonPrice}"], ["Carries", "{WagonOilStorage} oil"], ["Most in a level", "{WagonHerd}, up to {up:wagon-herd-size-3.WagonHerd}"]]
go: [["Wagon calculator", "/calculators/wagons/"]]
see: ["Rig", "Silo", "Wagon Size", "Herd Size", "Horse"]
---
Takes [[Oil|oil]] from rigs to [[Silo|silos]] and companies. Wagons drive themselves.

## Telling them where to go

The arrows on [[Left Inc.]] and [[Right Inc.]] set how many wagons sell there. The rest collect oil from rigs and fill silos.

Wagons go to the rigs that need them most, so a rig about to overflow gets one first.

## How many you need

A wide pipe fills a rig in seconds. Buy wagons before you widen pipes. A wagon that is waiting around is cheaper than a [[Spillage|spill]].

A full wagon also counts as storage when your silos have no room.
