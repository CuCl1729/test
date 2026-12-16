#> test:boss/bar_gc_one
# 番号 n のボスがいればバーを残し(記録し直す)、いなければバーを消す
# @context 任意
# @input
#   macro {n}
#       ボスバーの番号
# @within function test:boss/bar_gc_loop

$scoreboard players set #boss_n test.boss.bar $(n)
scoreboard players set #boss_alive test.temporary 0
execute as @e[tag=boss] if score @s test.boss.bar = #boss_n test.boss.bar run scoreboard players set #boss_alive test.temporary 1
$execute if score #boss_alive test.temporary matches 0 run return run bossbar remove test:boss_$(n)
$data modify storage test: boss_world.bars append value {n:$(n)}
