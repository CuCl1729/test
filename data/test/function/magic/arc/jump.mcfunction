#> test:magic/arc/jump
# 連鎖: 当たった敵(tag=arc_hit)を覚え、まだ当たっていない一番近い敵へ向きを変えて飛び続ける。
# 跳ねたら1(弾は消さない)、残りの回数か跳ね先が無ければ0(呼び出し元が分裂・消去を続ける)
# shortcut: 飛んでいる途中で当たらないのは直前に当たった敵だけ(test.magic.skip)。前に当たった敵が途中にいると、また当たる
# @context 投射体(その位置で)
# @within function test:projectile/move/body
data modify storage test: arc_work set value {hit:[]}
data modify storage test: arc_work.hit set from entity @s data.arc.hit
scoreboard players set #homing_eid test.temporary 0
execute as @e[tag=arc_hit] run function test:magic/arc/remember
data modify entity @s data.arc.hit set from storage test: arc_work.hit
scoreboard players operation @s test.magic.skip = #homing_eid test.temporary

execute store result score #arc_n test.temporary run data get entity @s data.arc.count
execute if score #arc_n test.temporary matches ..0 run return run function test:magic/arc/end

data modify storage test: arc_work.q set from storage test: arc_work.hit
function test:magic/arc/skip_loop
function test:magic/arc/pick with entity @s data.arc
execute unless entity @e[tag=arc_next] run return run function test:magic/arc/end

execute store result entity @s data.arc.count int 1 run scoreboard players remove #arc_n test.temporary 1
execute store result score #big_p test.temporary run data get entity @s data.arc.rate
function test:damage/set/scale {who:"@s"}
rotate @s facing entity @n[tag=arc_next] eyes
scoreboard players set @s test.time 0
execute as @n[tag=arc_next] run function test:magic/homing/mark
execute if data entity @s data.homing run scoreboard players operation @s test.homing.target = #homing_eid test.temporary
tag @e remove split_hit
tag @a remove damage_attacker
function test:magic/arc/end
return 1
