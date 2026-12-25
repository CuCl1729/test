#> test:enchant/hit/kill_heal
# 攻撃の場面の付与者(buff_from.caster)が生きていれば、最大HPの ench.heal % を回復する
# @context このヒットで倒れた相手
# @within function test:enchant/hit
tag @s add ench_healed
execute store result score #en_caster test.temporary run data get storage test: buff_from.caster
data modify storage test: ench_hit.heal set value {stat:"hp",percent:0,flat:0}
data modify storage test: ench_hit.heal.percent set from storage test: buff_from.ench.heal
execute as @a[scores={test.status.alive=1},tag=!downed] if score @s OhMyDatID = #en_caster test.temporary run function test:consumable/heal with storage test: ench_hit.heal
