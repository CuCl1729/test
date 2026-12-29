#> test:smith/fuse/cost
# @input
#   macro {fuse_xp_levels}
# @within function test:smith/fuse
execute if entity @a[tag=station_user,limit=1,gamemode=creative] run return 1
$scoreboard players set #sm_need test.temporary $(fuse_xp_levels)
scoreboard players set #sm_have test.temporary 0
execute store result score #sm_have test.temporary run xp query @a[tag=station_user,limit=1] levels
$execute if score #sm_have test.temporary < #sm_need test.temporary run tellraw @a[tag=station_user,limit=1] {text:"足りない: 経験値 Lv$(fuse_xp_levels)",color:"red"}
execute if score #sm_have test.temporary < #sm_need test.temporary run return 0
return 1
