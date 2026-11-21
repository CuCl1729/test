#> test:debug/recipe_materials_vanilla
# @context プレイヤー
# @input
#   macro {id, count}
#       バニラのアイテム
# @within function test:debug/recipe_materials_give

$give @s minecraft:$(id) $(count)
