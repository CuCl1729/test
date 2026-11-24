#> test:debug/menu/enemy_button
# 「[id]」(押すと今いる次元のすぐ横に召喚)の1行を出す
# @input
#   macro {id}
#       敵のid
# @within function test:debug/menu/enemy_loop

$tellraw @s [{text:"[$(id)]",color:"red",click_event:{action:"run_command",command:"/function test:debug/spawn_enemy_id {id:$(id)}"}},{text:" 近くに召喚 ",color:"dark_gray"},{text:"[エッグ]",color:"aqua",click_event:{action:"run_command",command:"/function test:spawn/egg/give {id:$(id)}"}}]
