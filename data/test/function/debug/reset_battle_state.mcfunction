#> test:debug/reset_battle_state
# @context 戦闘状態をリセットしたい対象(プレイヤー・敵どちらでも)
# @within function test:debug/reset_arena

scoreboard players set @s test.battle.id 0
scoreboard players set @s test.battle.turn_order 0
scoreboard players set @s test.battle.arena 0
tag @s remove battle_member

execute if score @s test.status.alive matches 0 run scoreboard players operation @s test.status.hp.hi = @s test.status.hp_max.hi
execute if score @s test.status.alive matches 0 run scoreboard players operation @s test.status.hp.lo = @s test.status.hp_max.lo
function test:status/hp/sync

function test:buff/clear {reason:"reset"}

tag @s remove downed
scoreboard players set @s test.status.downed_timer 0
effect clear @s minecraft:blindness
effect clear @s minecraft:slowness
effect clear @s minecraft:weakness