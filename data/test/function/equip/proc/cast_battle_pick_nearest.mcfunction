#> test:equip/proc/cast_battle_pick_nearest
# 同じ戦闘で生きている敵のうち、一番近い1体に battle_target を付ける
# @context 唱えるプレイヤー(at @s)
# @within function test:equip/proc/cast_battle_projectile

execute as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1},sort=nearest] if score @s test.battle.id = #proc_cast_battle test.battle.id run return run tag @s add battle_target
