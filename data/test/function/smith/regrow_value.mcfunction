#> test:smith/regrow_value
# @macro i / type: サブステの添字と種類。値 = 表(loot.table.substatus)のその種類の値 ×(1 + grow)。表に無い種類は変えない
$execute unless data storage test: loot.table.substatus[{type:"$(type)"}] run return 0
$execute store result score #sm_v test.temporary run data get storage test: loot.table.substatus[{type:"$(type)"}].value 100
$execute store result score #sm_g test.temporary run data get storage test: smith.cd.substatus[$(i)].grow
scoreboard players add #sm_g test.temporary 1
scoreboard players operation #sm_v test.temporary *= #sm_g test.temporary
$execute store result storage test: smith.cd.substatus[$(i)].value double 0.01 run scoreboard players get #sm_v test.temporary
