#> test:debug/recipe_materials_material
# @context プレイヤー
# @input
#   macro {id, count}
#       素材
# @within function test:debug/recipe_materials_give

$function test:item/material/give {id:"$(id)",count:$(count)}
