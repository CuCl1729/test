#> test:debug/menu/enemy_button
# 「[id]」(押すと今いる次元のすぐ横に召喚)の1行を出す
# @input
#   macro {id}
#       敵のid
# @within function test:debug/menu/enemy_loop

$function test:debug/menu/btn {label:"$(id) 召喚",cmd:"function test:debug/spawn_enemy_id {id:$(id)}"}
$function test:debug/menu/btn {label:"$(id) エッグ",cmd:"function test:spawn/egg/give {id:$(id)}"}
