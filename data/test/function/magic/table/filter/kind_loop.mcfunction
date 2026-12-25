#> test:magic/table/filter/kind_loop
# 種類ごとの絞り込みボタンを storage test: magic_table.kq の順に足す
# @context プレイヤー
# @within
#   function test:magic/table/filter/kind_loop
#   function test:magic/table/filter/list

execute unless data storage test: magic_table.kq[0] run return 0
data modify storage test: magic_table.k set from storage test: magic_table.kq[0]
data remove storage test: magic_table.kq[0]
function test:magic/table/filter/kind_btn with storage test: magic_table.k
function test:magic/table/filter/kind_loop
