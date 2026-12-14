#> test:status/gear/big_parts
# 内部。大きな数のステータス(asset.big_stat)で、基礎値 test.status.base.<名前> と防具の集計 test.equip.<名前>_add
# ({hi,lo}。int の小計には入れていない)を核の参照として buff_eval.arg に足し、結果も {hi,lo} で受け取るようにする。
# 基礎値は乗率の各部品にもかかり(test:status/gear/wide と同じ展開)、防具の集計は乗率のあとに足す
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:consumable/heal
#   function test:status/gear/one
data modify storage test: status_gear.ex.refs set value [{hi:0,lo:0}]
$execute store result storage test: status_gear.ex.refs[0].hi int 1 run scoreboard players get @s test.status.base.$(status).hi
$execute store result storage test: status_gear.ex.refs[0].lo int 1 run scoreboard players get @s test.status.base.$(status).lo
data modify storage test: status_gear.ex.pct set from storage test: status_gear.p.m
data modify storage test: status_gear.ex.pct prepend value 10000
function test:status/gear/ex_ref

data modify storage test: status_gear.ex.refs set value [{hi:0,lo:0}]
$execute store result storage test: status_gear.ex.refs[0].hi int 1 run scoreboard players get @s test.equip.$(status)_add.hi
$execute store result storage test: status_gear.ex.refs[0].lo int 1 run scoreboard players get @s test.equip.$(status)_add.lo
data modify storage test: status_gear.ex.pct set value [10000]
function test:status/gear/ex_ref

data remove storage test: status_gear.ex
data modify storage test: buff_eval.arg.big set value 1b
