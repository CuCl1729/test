#> test:battle/action/flee_move
# 逃げた人の周り(前後左右12ブロック)が読み込まれたら、向いている方(敵の戻り先)と反対へ離し、猶予を始める。
# 100 tick 待っても読み込まれなければ離さずに猶予を始める
# @context 印 flee_pending の付いたプレイヤー(その場で)
# @within function test:battle/action/flee_wait

execute if score @s test.battle.flee_wait matches 100.. run return run function test:battle/action/flee_grace
execute unless loaded ~12 ~ ~12 run return 0
execute unless loaded ~-12 ~ ~12 run return 0
execute unless loaded ~12 ~ ~-12 run return 0
execute unless loaded ~-12 ~ ~-12 run return 0

execute store result score #flee_moved test.temporary rotated as @s rotated ~ 0 run function test:battle/action/flee_dir
execute if score #log_battle test.debug.enabled matches 1 run function test:debug/trace/battle/flee
function test:battle/action/flee_grace
