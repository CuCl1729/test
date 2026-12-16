#> test:debug/recipe_materials_one
# 1回分の材料(asset.recipe.<id>.inputs)を渡す
# @context プレイヤー
# @input
#   macro {id}
#       レシピのid
# @within
#   function test:debug/recipe_materials_give
#   function test:debug/recipe_materials_loop

$data modify storage test: debug_work.iq set from storage test: asset.recipe.$(id).inputs
function test:debug/recipe_materials_input
