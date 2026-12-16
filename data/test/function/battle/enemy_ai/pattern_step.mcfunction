#> test:battle/enemy_ai/pattern_step
# 行動パターンの i 番目の手を出す。attack / defend はそのまま、ほかはその敵の同じ id のギミック(params ごと)
# @context 手番の敵
# @input
#   macro {i}
#       行動パターンの何番目(0から)
# @within function test:battle/enemy_ai/pattern

$data modify storage test: enemy_ai_work.pat.step set from entity @s data.ai.pattern[$(i)]
execute if data storage test: enemy_ai_work.pat{step:"attack"} run return run function test:battle/action/attack
execute if data storage test: enemy_ai_work.pat{step:"defend"} run return run function test:battle/action/defend
function test:battle/enemy_ai/pattern_gimmick with storage test: enemy_ai_work.pat
