#> test:buff/migrate_big/row
# 内部。効果行を1つずつ取り、大きな数のステータスの加算行と、HP・MPの回復・消耗の行なら value を直して戻す
# @within
#   function test:buff/migrate_big/row
#   function test:buff/migrate_big/unit
execute unless data storage test: buff_work.mb.rows[0] run return 0
data modify storage test: buff_work.mb.row set from storage test: buff_work.mb.rows[0]
data remove storage test: buff_work.mb.rows[0]
execute if data storage test: buff_work.mb.row{kind:"stat",mode:"add"} run function test:buff/migrate_big/row_one with storage test: buff_work.mb.row
execute if data storage test: buff_work.mb.row{kind:"heal"} if data storage test: buff_work.mb.row.value run function test:buff/migrate_big/value {p:"buff_work.mb.row.value"}
execute if data storage test: buff_work.mb.row{kind:"damage"} if data storage test: buff_work.mb.row.value run function test:buff/migrate_big/value {p:"buff_work.mb.row.value"}
data modify storage test: buff_work.mb.u.eff.effects append from storage test: buff_work.mb.row
function test:buff/migrate_big/row
