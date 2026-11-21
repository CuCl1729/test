#> test:debug/npc_goto
# test:action のその NPC の前(z+2)へ移る
# @context プレイヤー
# @input
#   macro {id}
#       NPC id
# @within function test:debug/npc_list_show

$function test:debug/npc_goto_at with storage test: asset.npc.$(id)
