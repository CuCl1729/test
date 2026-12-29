#> test:debug/recipe_materials_give
# @context プレイヤー
# @input
#   macro {kind, id, count}
#       材料1種類(material / vanilla / ore)
# @within
#   function test:debug/recipe_materials_give
#   function test:debug/recipe_materials_input

$function test:debug/recipe_materials_$(kind) {id:"$(id)",count:$(count)}
