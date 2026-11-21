#> test:talk/goto
# @context プレイヤー
# @input
#   macro {npc, node}
#       その NPC の位置で、ノードの関数(test:talk/generated/node/<id>)を呼ぶ(全員のノードは NPC の近くの人に出すため)
# @within
#   function test:talk/press_go
#   function test:talk/skip_go
#   function test:talk/start

$execute at @e[type=interaction,tag=npc_i,tag=npc.$(npc),sort=nearest,limit=1] run function test:talk/generated/node/$(node)
