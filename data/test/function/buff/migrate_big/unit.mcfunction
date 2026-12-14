#> test:buff/migrate_big/unit
# 内部。段を1つずつ取り、効果行の値と参照値を直して mb.g.units へ戻す
# @within
#   function test:buff/migrate_big/group
#   function test:buff/migrate_big/unit
execute unless data storage test: buff_work.mb.units[0] run return 0
data modify storage test: buff_work.mb.u set from storage test: buff_work.mb.units[0]
data remove storage test: buff_work.mb.units[0]

data modify storage test: buff_work.mb.rows set value []
execute if data storage test: buff_work.mb.u.eff.effects run data modify storage test: buff_work.mb.rows set from storage test: buff_work.mb.u.eff.effects
execute if data storage test: buff_work.mb.u.eff.effects run data modify storage test: buff_work.mb.u.eff.effects set value []
function test:buff/migrate_big/row

data modify storage test: buff_work.mb.stats set from storage test: asset.buff.stats
execute if data storage test: buff_work.mb.u.eff.refs run function test:buff/migrate_big/ref
# 今のHP・MPの参照値(asset.buff.stats には無い)
execute if data storage test: buff_work.mb.u.eff.refs.hp run function test:buff/migrate_big/value {p:"buff_work.mb.u.eff.refs.hp"}
execute if data storage test: buff_work.mb.u.eff.refs.mp run function test:buff/migrate_big/value {p:"buff_work.mb.u.eff.refs.mp"}

data modify storage test: buff_work.mb.g.units append from storage test: buff_work.mb.u
function test:buff/migrate_big/unit
