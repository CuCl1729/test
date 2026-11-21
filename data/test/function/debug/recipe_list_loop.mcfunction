#> test:debug/recipe_list_loop
# debug_work.give_queue(asset.recipe_ids のコピー)を1件ずつ出す
# @context プレイヤー
# @within
#   function test:debug/recipe_list
#   function test:debug/recipe_list_loop

execute unless data storage test: debug_work.give_queue[0] run return 0
data modify storage test: debug_work.sa set value {id:""}
data modify storage test: debug_work.sa.id set from storage test: debug_work.give_queue[0]
function test:debug/recipe_list_one with storage test: debug_work.sa
data remove storage test: debug_work.give_queue[0]
function test:debug/recipe_list_loop
