#> test:battle/ui/clear_items/type
# @input
#   macro {id}
#       手元から消すタイプアイコンのid
# @within function test:battle/ui/clear_items/type_loop

$clear @s *[custom_data~{test:{skill_choice:"$(id)"}}]
