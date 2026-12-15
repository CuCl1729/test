#> test:research/knowledge_lore_sp
# @input
#   macro {sp}
#       スキルポイント
# @within function test:research/knowledge_lore

$data modify storage test: research_work.ksp set value {text:"スキルポイント $(sp)",color:"yellow"}
