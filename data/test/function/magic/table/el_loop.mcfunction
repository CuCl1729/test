#> test:magic/table/el_loop
# magic_table.els(タイプ、効果の順)の先頭から、覚えた要素だけボタンにする
# @context プレイヤー(please実行済み)
# @within
#   function test:magic/table/el_loop
#   function test:magic/table/open

execute unless data storage test: magic_table.els[0] run return 0
data modify storage test: magic_table.el set from storage test: magic_table.els[0]
data remove storage test: magic_table.els[0]
function test:magic/registry/known_check with storage test: magic_table.el
execute if score #known test.temporary matches 1 run function test:magic/table/el_btn with storage test: magic_table.el
function test:magic/table/el_loop
