#> test:magic/table/elements/loop
# magic_table.els(1つの種類の要素)の先頭から、覚えた要素だけボタンにする(アイコンの無い要素は ・)
# @context プレイヤー(please実行済み)
# @within
#   function test:magic/table/elements/kind
#   function test:magic/table/elements/loop

execute unless data storage test: magic_table.els[0] run return 0
data modify storage test: magic_table.el set from storage test: magic_table.els[0]
data remove storage test: magic_table.els[0]
execute unless data storage test: magic_table.el.icon run data modify storage test: magic_table.el.icon set value "・"
function test:magic/registry/known_check with storage test: magic_table.el
data modify storage test: magic_table.el.form set from storage test: magic_table.form
execute if score #known test.temporary matches 1 run function test:magic/table/elements/btn with storage test: magic_table.el
function test:magic/table/elements/loop
