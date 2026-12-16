#> test:magic/crafter/stage_bad_text
# @input
#   macro {n, why}
#       n    段の番号
#       why  理由
# @within function test:magic/crafter/stage_bad
$data modify storage test: registry_work.invalid_reason set value "$(n)段: $(why)"
