#> test:battle/slot/pick_loop
# #slot_i が使われていれば次の番号へ進む
# @context 参加者
# @within
#   function test:battle/slot/pick
#   function test:battle/slot/pick_loop

scoreboard players set #slot_used test.temporary 0
execute if entity @s[type=player] as @a[tag=battle_member] if score @s test.battle.id = #slot_battle test.battle.id if score @s test.battle.slot = #slot_i test.temporary run scoreboard players set #slot_used test.temporary 1
execute if entity @s[type=!player] as @e[type=!player,tag=battle_member] if score @s test.battle.id = #slot_battle test.battle.id if score @s test.battle.slot = #slot_i test.temporary run scoreboard players set #slot_used test.temporary 1
execute if score #slot_used test.temporary matches 0 run return 0
scoreboard players add #slot_i test.temporary 1
function test:battle/slot/pick_loop
