#> test:debug/npc_list_line
# @context プレイヤー
# @input
#   macro {id}
#       NPC id
# @within function test:debug/npc_list_loop

$function test:debug/npc_list_show with storage test: asset.npc.$(id)
