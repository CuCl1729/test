#> test:debug/give_ores_loop
# debug_work.give_queue の原石を1種類ずつ、レア度1〜5で渡す
# @context プレイヤー
# @within
#   function test:debug/give_ores
#   function test:debug/give_ores_loop

execute unless data storage test: debug_work.give_queue[0] run return 0

data modify storage test: debug_work.give_arg.id set from storage test: debug_work.give_queue[0]
function test:debug/give_ore with storage test: debug_work.give_arg

data remove storage test: debug_work.give_queue[0]
function test:debug/give_ores_loop
