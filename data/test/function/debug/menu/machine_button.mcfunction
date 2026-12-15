#> test:debug/menu/machine_button
# @input
#   macro {id, name}
#       機械の種類と名前
# @within function test:debug/menu/machine_line

$function test:debug/menu/btn {label:"$(name) エッグ",cmd:"function test:machine/give_egg {id:$(id)}"}
$function test:debug/menu/btn {label:"$(name) 足元に設置",cmd:"function test:debug/spawn_machine {id:$(id)}"}
