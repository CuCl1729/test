#> test:debug/npc_list/line
# @context プレイヤー
# @input
#   macro {id}
#       NPC id
# @within function test:debug/npc_list/loop

$function test:debug/npc_list/show with storage test: asset.npc.$(id)
