#> test:magic/table/elements/kinds
# 覚えた要素のボタンを、種類の順(storage test: magic_table.kq)に足す
# @context プレイヤー
# @within
#   function test:magic/table/elements/kinds
#   function test:magic/table/elements/list

execute unless data storage test: magic_table.kq[0] run return 0
data modify storage test: magic_table.k set from storage test: magic_table.kq[0]
data remove storage test: magic_table.kq[0]
function test:magic/table/elements/kind with storage test: magic_table.k
function test:magic/table/elements/kinds
