#> test:buff/migrate_big/ref
# 内部。asset.buff.stats を1件ずつ取り、大きな数のステータスの参照値 eff.refs.<名前> を直す
# @within
#   function test:buff/migrate_big/ref
#   function test:buff/migrate_big/unit
execute unless data storage test: buff_work.mb.stats[0] run return 0
data modify storage test: buff_work.mb.s.stat set from storage test: buff_work.mb.stats[0]
data remove storage test: buff_work.mb.stats[0]
function test:buff/migrate_big/ref_one with storage test: buff_work.mb.s
function test:buff/migrate_big/ref
