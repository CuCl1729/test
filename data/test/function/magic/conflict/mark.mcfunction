#> test:magic/conflict/mark
# 競合グループを持つ要素を組み立てに入れるとき、同じグループの別の要素がもう入っていれば magic.loot.conflict_bad を立てる
# (magic.loot は test:asset/magic/reset で段ごとに消える)
# @input
#   macro {id, conflict}
#       要素の登録(test:init/asset/magic/generated/elements)
# @within function test:asset/magic/run
$execute if data storage test: magic.loot.conflict.$(conflict) unless data storage test: magic.loot.conflict{$(conflict):"$(id)"} run data modify storage test: magic.loot.conflict_bad set value 1b
$data modify storage test: magic.loot.conflict.$(conflict) set value "$(id)"
