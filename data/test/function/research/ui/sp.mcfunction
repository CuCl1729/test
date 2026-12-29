#> test:research/ui/sp
# @input
#   macro {sp}
#       スキルポイント
# @within function test:research/ui/list

$data modify storage test: research_work.ksp set value {text:"スキルポイント $(sp)",color:"yellow"}
