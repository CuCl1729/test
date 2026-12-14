#> test:battle/action/job_skill/handler/damage_cone
# macro展開されている(angle/reachはターン制では対象選択が無いため見た目上使わない。
# リアルタイムと宣言を共通にするため受け取るだけ)。ターン制には実際の位置関係が無いため、
# 生存している敵全員へ当てる(test:battle/action/skill_cast/aoeと同じ「対象選択を挟まず全体に
# 当てる」形)。装備中の武器ではなく職業レベル由来の火力(test.status.atk×倍率)にする
# @context 詠唱者(手番)
# @input
#   macro {multiplier, mp_cost}
#       このスキルのparamsがそのまま
# @within function test:battle/action/job_skill_dispatch

$scoreboard players set #mp_cost test.job.work $(mp_cost)

scoreboard players set #skill_sufficient test.temporary 0
execute if score @s test.status.mp >= #mp_cost test.job.work run scoreboard players set #skill_sufficient test.temporary 1

execute if score #skill_sufficient test.temporary matches 0 run tellraw @s [{text:"MPが足りません",color:gray}]
execute if score #skill_sufficient test.temporary matches 0 run return run function test:battle/action/mp_short

scoreboard players operation @s test.status.mp -= #mp_cost test.job.work

scoreboard players set #damage test.fire_damage.hi 0
scoreboard players set #damage test.fire_damage.lo 0
scoreboard players set #damage test.water_damage.hi 0
scoreboard players set #damage test.water_damage.lo 0
scoreboard players set #damage test.wood_damage.hi 0
scoreboard players set #damage test.wood_damage.lo 0
scoreboard players set #damage test.metal_damage.hi 0
scoreboard players set #damage test.metal_damage.lo 0
scoreboard players set #damage test.earth_damage.hi 0
scoreboard players set #damage test.earth_damage.lo 0

$scoreboard players set #big_p test.temporary $(multiplier)
function test:damage/atk_pct {el:"physics"}

scoreboard players set #damage test.def.pene 0
scoreboard players operation #damage test.def.pene = @s test.def.pene
scoreboard players set #damage test.physics_resist.pene 0
scoreboard players operation #damage test.physics_resist.pene = @s test.physics_resist.pene

scoreboard players operation #damage test.status.crit_rate = @s test.status.crit_rate
scoreboard players operation #damage test.status.crit_damage = @s test.status.crit_damage
scoreboard players operation #damage test.status.crit_damage /= #100 test.constant

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" のスキル！",color:gold}]

# damage_attacker はダメージ表示用、battle_attacker は命中時の効果(test:battle/action/attack_hit_buff)用
tag @s add damage_attacker
tag @s add battle_attacker
execute as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] run function test:battle/action/job_skill/hit_one
tag @s remove damage_attacker
tag @s remove battle_attacker

function test:battle/turn_end
