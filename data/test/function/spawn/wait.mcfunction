#> test:spawn/wait
# 出した敵がいなくなったので、今から復活時間(敵のタブの「復活時間」、秒)を数え始める
# @input
#   macro {id, enemy, dim}
# @within function test:spawn/check
$execute store result score #spawn_wait test.temporary run data get storage test: asset.enemy.$(enemy).respawn 20
scoreboard players operation #spawn_wait test.temporary += #spawn_now test.temporary
$execute store result storage test: spawn_state.$(dim).$(id).ready_at int 1 run scoreboard players get #spawn_wait test.temporary
