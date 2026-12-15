#> test:debug/menu/vein_button
# 「[id] [エッグ] 足元に設置(両マップ)」の1行を出す
# @input
#   macro {id}
#       鉱脈のid
# @within function test:debug/menu/vein_loop

$function test:debug/menu/btn_tip {label:"$(id) 設置",cmd:"function test:debug/spawn_vein {id:$(id)}",tip:"足元に設置(両マップ)"}
$function test:debug/menu/btn_tip {label:"$(id) エッグ",cmd:"function test:mine/egg/give {id:$(id)}",tip:"エッグを使った所に設置(両マップ)"}
