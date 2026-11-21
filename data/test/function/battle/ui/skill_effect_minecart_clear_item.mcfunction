#> test:battle/ui/skill_effect_minecart_clear_item
# @input
#   macro {id}
#       手元から消す効果アイコンのid
# @within function test:battle/ui/skill_effect_minecart_clear_loop

$clear @s *[custom_data~{test:{skill_effect:"$(id)"}}]
