#> test:talk/range_check
# @context プレイヤー
# @input
#   macro {npc}
#       話している NPC
# @within function test:talk/range

$execute unless entity @e[type=interaction,tag=npc_i,tag=npc.$(npc),distance=..8] run function test:talk/end
