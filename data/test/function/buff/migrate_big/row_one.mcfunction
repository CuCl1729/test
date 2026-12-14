#> test:buff/migrate_big/row_one
# 内部。
# @input
#   macro {stat}
#       行のステータス名
# @within function test:buff/migrate_big/row
$execute if data storage test: asset.big_stat.$(stat) if data storage test: buff_work.mb.row.value run function test:buff/migrate_big/value {p:"buff_work.mb.row.value"}
