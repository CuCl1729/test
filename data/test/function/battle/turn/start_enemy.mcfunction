#> test:battle/turn/start_enemy
# 行動は少し待ってから test:battle/turn/enemy_delay_resolve → test:battle/enemy_ai/decide で決める
# 即座に行動すると一瞬でターンが終わってしまうため、少し間を置いてから行動する
# @context 現在手番の敵
# @within function test:battle/turn/start_actor

tellraw @a[distance=..64] ["",{text:"敵のターン",color:red},{text:" ― 行動を選んでいます...",color:gray}]

# この手番にあと何回動くか(シートの「行動回数」− 1。無ければ0)。test:battle/turn_end → enemy_again が使う
scoreboard players set @s test.ai.actions 1
execute if data entity @s data.actions store result score @s test.ai.actions run data get entity @s data.actions
scoreboard players remove @s test.ai.actions 1

execute store result score @e[tag=battle_marker,sort=nearest,limit=1] test.battle.enemy_delay run data get storage test: asset.config.enemy_delay
