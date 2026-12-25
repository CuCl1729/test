#> test:buff/migrate_big/group
# 内部。台帳の段のまとまりを1件ずつ取り、段を直して mb.out へ積み直す
# @within
#   function test:buff/migrate_big/group
#   function test:buff/migrate_big/run
execute unless data storage test: buff_work.mb.groups[0] run return 0
data modify storage test: buff_work.mb.g set from storage test: buff_work.mb.groups[0]
data remove storage test: buff_work.mb.groups[0]

data modify storage test: buff_work.mb.units set value []
execute if data storage test: buff_work.mb.g.units run data modify storage test: buff_work.mb.units set from storage test: buff_work.mb.g.units
execute if data storage test: buff_work.mb.g.units run data modify storage test: buff_work.mb.g.units set value []
function test:buff/migrate_big/unit

data modify storage test: buff_work.mb.out append from storage test: buff_work.mb.g
function test:buff/migrate_big/group
