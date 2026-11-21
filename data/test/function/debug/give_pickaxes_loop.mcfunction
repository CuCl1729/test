#> test:debug/give_pickaxes_loop
# debug_work.give_queue のidのツルハシを1本ずつ渡す
# @context プレイヤー
# @within
#   function test:debug/give_pickaxes
#   function test:debug/give_pickaxes_loop

execute unless data storage test: debug_work.give_queue[0] run return 0

data modify storage test: debug_work.give_arg.id set from storage test: debug_work.give_queue[0]
function test:item/pickaxe/give with storage test: debug_work.give_arg

data remove storage test: debug_work.give_queue[0]
function test:debug/give_pickaxes_loop
