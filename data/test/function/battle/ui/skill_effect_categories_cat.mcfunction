#> test:battle/ui/skill_effect_categories_cat
# フラグを立てる
# @input
#   macro {category_id}
#       受け付けるcategory名
# @within function test:battle/ui/skill_effect_categories_cat_loop

$data modify storage test: registry_work.combo.categories.$(category_id) set value 1b
