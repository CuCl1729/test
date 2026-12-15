#> test:item/pickaxe/lore
# 説明文を「⛏ ランク 2」の1行にする
# @input
#   macro {rank}
#       ツルハシのランク(ほかのキーも渡ってくるが使わない)
# @within function test:item/pickaxe/build

$data modify storage test: loot.item.components."minecraft:lore" set value [[{text:"\uE076 ランク ",color:"gray",italic:false},{text:"$(rank)",color:"aqua",italic:false}]]
