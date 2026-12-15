#> test:debug/npc_list_show
# @context プレイヤー
# @input
#   macro {id, name, role, x, y, z}
#       NPC の定義
# @within function test:debug/npc_list_line

$function test:debug/menu/link {key:"l0",label:"[移動]",cmd:"function test:debug/npc_goto {id:$(id)}"}
$tellraw @s [{text:" $(name) ",color:"yellow"},{text:"$(id) $(role) $(x) $(y) $(z) ",color:"gray"},{storage:"test:",nbt:"debug_work.link.l0",interpret:true}]
