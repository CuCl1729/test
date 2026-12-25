#> test:magic/table/line/stage_conflict
# 今の段に入った競合グループの要素を magic_table.cur.conflict.<グループ> に覚える(同じグループの別の要素のボタンを暗くするため)
# @input
#   macro {id, conflict}
#       要素の登録
# @within function test:magic/table/line/stage_add
$data modify storage test: magic_table.cur.conflict.$(conflict) set value "$(id)"
