---
title: Magma
names: [lava]
pic: SingleGame_Lava_Slider_Button
night: true
order: 6
facts: [["Found in", "[[campaigns:the-heat-is-on|The Heat Is On]]"], ["Stops pipes", "Until you own [[Heat Resistance]]"], ["Found by", "Moles with [[Mole Magma]], and the [[Scanner|scanner]]"]]
see: ["Heat", "Gas growth", "Oil to gas conversion", "Magma and gas growth"]
fields: [HeatResistance, ElbowLavaHeat, HeatGasGrowth, HeatConversionAmount, HeatConversionDelay, MoleLavaRadiusSquared]
---
Magma blocks pipes at first. Once you own [[Heat Resistance]] you can drill straight into it, and with [[Conductivity]] the pipes in it get hot.

{% art scene-magma | A pipe carrying heat from magma to a gas pocket | Heat goes along the pipe from the magma into the gas. %}

## What the heat is for

- Hot pipes move oil up to {=(1 + HeatOilSpeedModifier) * 100:0}% as fast.
- Hot pipes in [[Gas|gas]] make it grow, with [[Gas Growth]].
- Hot pipes in [[Oil|oil]] can turn it into gas, with [[Oil Conversion]].

Heat fades along the way, so short pipes from the magma work best. The numbers are on [[Heat]].
