#> test:debug/menu/fish_button
# @input
#   macro {id}
#       中身のid
# @within function test:debug/menu/fish_loop

$tellraw @s [{text:"[$(id)]",color:"aqua",click_event:{action:"run_command",command:"/function test:debug/give_fish_token {id:$(id)}"}},{text:" の目印",color:"dark_gray"}]
