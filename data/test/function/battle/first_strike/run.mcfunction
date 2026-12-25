#> test:battle/first_strike/run
# 戦闘を始めた一撃で予約された防具の自動発動を、戦闘を始める前にその場で発動する。
# 対象は戦闘を始めると参加する敵(叩いた敵と、8ブロック以内の戦闘外の敵)。計算はターン制の自動発動と同じで、
# 投射は弾を飛ばさずに叩いた敵へ当てる。倒した敵は kill だけが付き、test:battle/reward/field_kill が報酬を払う。
# 生き残った敵の数を #fs_alive に入れる
# @context 戦闘を始める一撃を当てたプレイヤー(test:turn、その場で)
# @within function test:action/finish

execute as @e[tag=enemy,distance=..8,scores={test.status.alive=1}] unless score @s test.battle.id matches 1.. run tag @s add fs_foe
execute as @e[tag=hit,tag=enemy,scores={test.status.alive=1}] unless score @s test.battle.id matches 1.. run tag @s add fs_foe
# ターン制の処理は戦闘番号の一致で相手を見るので、戦闘前の全員を0にそろえる
scoreboard players set @s test.battle.id 0
scoreboard players set @e[tag=fs_foe] test.battle.id 0

scoreboard players set #fs_ran test.temporary 1
tag @s add first_strike
function test:equip/proc/run
tag @s remove first_strike

execute store result score #fs_alive test.temporary if entity @e[tag=fs_foe,scores={test.status.alive=1}]
tag @e remove fs_foe
