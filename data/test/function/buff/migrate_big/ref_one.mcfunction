#> test:buff/migrate_big/ref_one
# 内部。
# @input
#   macro {stat}
#       ステータス名
# @within function test:buff/migrate_big/ref
$execute if data storage test: asset.big_stat.$(stat) if data storage test: buff_work.mb.u.eff.refs.$(stat) run function test:buff/migrate_big/value {p:"buff_work.mb.u.eff.refs.$(stat)"}
