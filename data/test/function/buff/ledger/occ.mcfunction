#> test:buff/ledger/occ
# n = この1回の処理の中で、その段にとって何回目の発生か(既定1)。
# 同じ処理の中で起きたことは同じ世界時刻なので、段ごとの経過時間が違っても n が同じなら同じ機会。
# 大きく時間が飛んで複数のタイマー地点を跨いだときだけ n が増えて別の機会になる
# @input
#   macro {id, event, reason}
# @within
#   function test:buff/ledger/add_loop
#   function test:buff/ledger/advance_interval
#   function test:buff/ledger/advance_timer_loop
#   function test:buff/ledger/drop_loop
#   function test:buff/ledger/evict_loop
#   function test:buff/ledger/maintain_one
#   function test:buff/ledger/take_loop

$data modify storage test: buff_ledger.work.occ append value {id:"$(id)",event:"$(event)",reason:"$(reason)",n:1,unit:{}}
data modify storage test: buff_ledger.work.occ[-1].unit set from storage test: buff_ledger.work.u
