#> test:magic/table/elements/conflict
# 最後の段に同じ競合グループの別の要素があれば、このボタンを暗くする
# @input
#   macro {id, conflict}
#       要素の登録
# @within function test:magic/table/elements/btn
$execute if data storage test: magic_table.cur.conflict.$(conflict) unless data storage test: magic_table.cur.conflict{$(conflict):"$(id)"} run data modify storage test: magic_table.c.extra[] merge value {color:"dark_gray"}
