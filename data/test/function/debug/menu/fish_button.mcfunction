#> test:debug/menu/fish_button
# @input
#   macro {id}
#       中身のid
# @within function test:debug/menu/fish_loop

$function test:debug/menu/btn {label:"$(id) の目印",cmd:"function test:debug/give_fish_token {id:$(id)}"}
