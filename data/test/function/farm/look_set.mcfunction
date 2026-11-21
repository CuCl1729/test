#> test:farm/look_set
# @context 魔法作物(interaction)
# @input
#   macro {block, age}
#       見た目のブロックと age
# @within function test:farm/look

$execute at @s align xyz as @e[type=block_display,tag=magic_crop_display,distance=..0.1] run data modify entity @s block_state set value {id:"$(block)",properties:{age:"$(age)"}}
