#> test:debug/recipe_materials_ore
# @context プレイヤー
# @input
#   macro {id, count}
#       原石(レア度1)
# @within function test:debug/recipe_materials_give

$function test:item/ore/give {id:"$(id)",rare:1,count:$(count)}
