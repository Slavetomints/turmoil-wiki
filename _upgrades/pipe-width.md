---
title: Pipe Width
ids: [pipe-width-2, pipe-width-3]
names: [wide pipes, bigger pipes, pipe size, width]
order: 1
go: [["Flow calculator", "/calculators/flow/"]]
see: ["Pipe", "Oil flow", "Joint Branch", "Pipe Reveal Range"]
---
Owning it lets you widen any [[Pipe|pipe]] during a level. Each step costs ${PipeUnitPrice} for every unit of pipe, the same as digging it did, so a pipe at full width costs three times its first price.

A wide pipe only helps when enough oil reaches it. One narrow piece anywhere in the line holds the rest back to {PipeOilTransfer} oil a second.

## Is it worth it

Yes, and early. The second step more than doubles what the first gives: {up:pipe-width-3.PipeOilTransfer} oil a second against {up:pipe-width-2.PipeOilTransfer}. Widen the pipe right under the [[Rig|rig]] first, then the pipes that several others feed into.

Gas gains much less, from {PipeGasTransfer} to {up:pipe-width-3.PipeGasTransfer} a second.
