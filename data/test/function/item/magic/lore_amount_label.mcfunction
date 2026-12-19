#> test:item/magic/lore_amount_label
# 内部。lore_work.amt.label を「ステータス」タブの <ref>_add の名前にする(無ければそのまま)
# @input
#   macro {ref}
#       ステータス名
# @within function test:item/magic/lore_amount
$data modify storage test: lore_work.amt.label set from storage test: loot.table.stat_display[{type:"$(ref)_add"}].label
