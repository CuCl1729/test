#> test:action/finish
# 先制攻撃で撃破した場合はアリーナのセットアップを省略し、その場で勝利扱いにする
# 叩いた敵が生きていて戦闘が始まるなら、その一撃で予約された防具の自動発動を先に発動する。
# 戦闘に参加する敵が全員倒れたら先制撃破、生き残りがいればその敵で戦闘を始める
# @within
#   function test:action/weapon/group
#   function test:attack/damage
scoreboard players set #fs_ran test.temporary 0
execute if dimension test:turn if entity @s[tag=equip_proc_queued] unless score @s test.battle.id matches 1.. unless entity @e[tag=hit,tag=enemy,scores={test.status.alive=0}] if entity @e[tag=hit,tag=enemy] run function test:battle/first_strike/run
execute if score #fs_ran test.temporary matches 1 if score #fs_alive test.temporary matches 0 run function test:battle/preemptive_kill
execute if score #fs_ran test.temporary matches 1 if score #fs_alive test.temporary matches 1.. run function test:battle/start

execute if score #fs_ran test.temporary matches 0 if dimension test:turn if entity @e[tag=hit,tag=enemy,scores={test.status.alive=0}] unless score @s test.battle.id matches 1.. run function test:battle/preemptive_kill
execute if score #fs_ran test.temporary matches 0 unless entity @e[tag=hit,tag=enemy,scores={test.status.alive=0}] if dimension test:turn if entity @e[tag=hit,tag=enemy] unless score @s test.battle.id matches 1.. run function test:battle/start

# 戦闘中の入り口(フィールドに残る battle_entrance)を叩くと、その戦闘に途中参加する
execute at @e[tag=hit,tag=battle_entrance,limit=1] run function test:battle/join

# 対象が戦闘開始でtest:arenaへ転送された場合、この時点のtag @eはtest:turn側しか見えないため個別に消す
tag @e remove hit
execute in test:arena run tag @e remove hit
