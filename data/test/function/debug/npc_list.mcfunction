#> test:debug/npc_list
# NPC の一覧を出す(押すと test:action のその NPC の前へ移る)
# @context プレイヤー
# @within function test:debug/menu/page/npc

tellraw @s {text:"― NPC ―",color:"gold"}
data modify storage test: debug_work.give_queue set from storage test: asset.npc_ids
function test:debug/npc_list_loop
