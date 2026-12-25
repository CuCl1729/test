#> test:magic/table/elements/kind
# 1つの種類の、覚えた要素のボタンを足す(絞り込んでいて、別の種類なら何もしない)
# @context プレイヤー
# @input
#   macro {id}
#       種類の id
# @within function test:magic/table/elements/kinds

$execute if data storage test: magic_table.filter unless data storage test: magic_table{filter:"$(id)"} run return 0
data modify storage test: magic_table.els set value []
$data modify storage test: magic_table.els append from storage test: asset.magic.types[{kind:"$(id)"}]
$data modify storage test: magic_table.els append from storage test: asset.magic.effects[{kind:"$(id)"}]
scoreboard players set #mt_new test.temporary 1
function test:magic/table/elements/loop
