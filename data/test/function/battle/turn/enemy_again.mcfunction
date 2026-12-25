#> test:battle/turn/enemy_again
# 1手番に何回も動く敵の、次の行動を予約する。生きていて、同じ戦闘に生きているプレイヤーがいるときだけ。
# 予約したら1を返す(呼び出し元の turn_end は手番を終えずに戻る)。間は最初の行動と同じ(定数 enemy_delay)
# @context 行動を終えた敵
# @within function test:battle/turn_end

execute if score @s test.status.alive matches 0 run return fail
scoreboard players operation #again_battle test.battle.id = @s test.battle.id
scoreboard players set #again_players test.temporary 0
execute as @a[tag=battle_member,distance=..64,scores={test.status.alive=1}] if score @s test.battle.id = #again_battle test.battle.id run scoreboard players add #again_players test.temporary 1
execute if score #again_players test.temporary matches 0 run return fail

scoreboard players remove @s test.ai.actions 1
execute store result score @e[tag=battle_marker,sort=nearest,limit=1] test.battle.enemy_delay run data get storage test: asset.config.enemy_delay
return 1
