#> test:debug/npc_goto_at
# @context プレイヤー
# @input
#   macro {x, y, z}
#       NPC の座標
# @within function test:debug/npc_goto

$execute in test:action positioned $(x) $(y) $(z) run tp @s ~0.5 ~ ~2.5
