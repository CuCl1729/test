#> test:battle/action/skill_list/add_weapons
# skill_list.wa(武器の技)を先頭から1件ずつ {kind:"weapon", i, label} にして積む(i は data.turn.wa の添字)
# @within
#   function test:battle/action/skill_list/add_weapons
#   function test:battle/action/skill_list/build
execute unless data storage test: skill_list.wa[0] run return 0
data modify storage test: skill_list.e set value {kind:"weapon",i:0}
execute store result storage test: skill_list.e.i int 1 run scoreboard players get #sl_i test.temporary
data modify storage test: skill_list.e.label set from storage test: skill_list.wa[0].label
data modify storage test: skill_list.out append from storage test: skill_list.e
data remove storage test: skill_list.wa[0]
scoreboard players add #sl_i test.temporary 1
function test:battle/action/skill_list/add_weapons
