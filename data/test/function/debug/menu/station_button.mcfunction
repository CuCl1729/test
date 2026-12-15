#> test:debug/menu/station_button
# @input
#   macro {id, name, color}
#       ステーションの種類・名前・色
# @within function test:debug/menu/station_line

$function test:debug/menu/btn {label:"$(name) 足元に設置",cmd:"function test:debug/spawn_station {id:$(id)}"}
