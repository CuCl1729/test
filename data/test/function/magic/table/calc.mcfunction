#> test:magic/table/calc
# 並べた要素(storage test: magic_table.build、要素idの一覧)から魔法を組み立てる。効果は magic.loot.status、名前は magic.loot.name
# @input
#   storage test: magic_table.build
# @within function test:magic/table/load

data modify storage test: magic_recipe.build set value []
execute if data storage test: magic_table.build[0] run data modify storage test: magic_recipe.build set from storage test: magic_table.build
# 魔法台には段ごとの数値設定は無い。前の生成レシピの残りが紛れ込まないよう必ず消す
data remove storage test: magic_recipe.settings
function test:magic/recipe/compile
function test:magic/build_name
