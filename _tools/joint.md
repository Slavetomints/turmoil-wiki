---
title: Joint
pic: elbow_planned
names: [elbow, joints, connection]
order: 6
fields: [ElbowMaxBranch, ElbowLavaHeat]
facts: [["Price", "${ElbowPrice}"], ["Close or open", "${ElbowWrapPrice}"], ["Pipes on one", "{ElbowMaxBranch}, up to {up:joint-branch-3.ElbowMaxBranch}"], ["Holds", "{ElbowOilStorage} oil"]]
see: ["Pipe", "Valve", "Joint Branch", "Thermal"]
---
The round piece at each end of a [[Pipe|pipe]]. New pipes start from a joint, and you can close one to stop everything passing through it.

## Closing joints

Click a joint to close it, and again to open it. Each click costs ${ElbowWrapPrice}. In [[campaigns:deeper-underground|Deeper Underground]] it's free. You can click a joint before its pipe is finished.

Reasons to close one:

- Send [[Gas|gas]] to a company instead of letting it blow out of the rig.
- Stop a rig from [[Spillage|spilling]].
- Start [[Thermal|growing gas]] with a loop.
