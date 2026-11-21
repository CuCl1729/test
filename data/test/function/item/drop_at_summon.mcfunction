#> test:item/drop_at_summon
# 実行位置に、動かないアイテムとして出す
# @input
#   macro {item}
#       落とすアイテム(loot.item のコピー)
# @within function test:item/drop_at

$summon item ~ ~ ~ {Item:$(item),Motion:[0.0d,0.0d,0.0d]}
