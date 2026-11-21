#> test:craft/custom/load_recipe
# @input
#   macro {recipe}
# @within function test:craft/custom/eval
$data modify storage test: craft_work.rec set from storage test: asset.recipe.$(recipe)
