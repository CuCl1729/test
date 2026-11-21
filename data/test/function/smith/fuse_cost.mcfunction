#> test:smith/fuse_cost
# @input
#   macro {fuse_xp_levels}
# @within function test:smith/fuse
$scoreboard players set #sm_need test.temporary $(fuse_xp_levels)
scoreboard players set #sm_have test.temporary 0
execute store result score #sm_have test.temporary run xp query @p[distance=..6] levels
$execute if score #sm_have test.temporary < #sm_need test.temporary run tellraw @p[distance=..6] {text:"足りない: 経験値 Lv$(fuse_xp_levels)",color:"red"}
execute if score #sm_have test.temporary < #sm_need test.temporary run return 0
return 1
