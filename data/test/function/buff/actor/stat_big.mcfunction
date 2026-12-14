#> test:buff/actor/stat_big
# 内部。test:buff/actor/stat_one の、大きな数のステータス(asset.big_stat)の後半。P は #passive_p test.big.hi / lo。
#   #ba_mode 0: buff_actor.passives に {stat,value:{hi,lo}} を足す
#   #ba_mode 1: buff_actor.refs.<名前> に P + R({hi,lo}。R = test.buff.flat.<名前>.hi / lo)を書く
# P + R が大きな数の範囲を出たら #ba_err を 1 にして断る(参照値は途中の値なので止めない)
# @input
#   macro {stat}
#       ステータス名
# @within function test:buff/actor/stat_one
$execute if score #ba_mode test.buff.work matches 0 run data modify storage test: buff_actor.passives append value {stat:"$(stat)",value:{hi:0,lo:0}}
execute if score #ba_mode test.buff.work matches 0 store result storage test: buff_actor.passives[-1].value.hi int 1 run scoreboard players get #passive_p test.big.hi
execute if score #ba_mode test.buff.work matches 0 store result storage test: buff_actor.passives[-1].value.lo int 1 run scoreboard players get #passive_p test.big.lo
execute if score #ba_mode test.buff.work matches 0 run return 1

scoreboard players operation #a test.big.hi = #passive_p test.big.hi
scoreboard players operation #a test.big.lo = #passive_p test.big.lo
$execute store result score #b test.big.hi run scoreboard players get @s test.buff.flat.$(stat).hi
$execute store result score #b test.big.lo run scoreboard players get @s test.buff.flat.$(stat).lo
function test:big/add
execute if score #big_ok test.temporary matches 0 run return run scoreboard players set #ba_err test.buff.work 1
execute if score #big_s test.temporary matches ..-2147483648 run return run scoreboard players set #ba_err test.buff.work 1

$data modify storage test: buff_actor.refs.$(stat) set value {hi:0,lo:0}
$execute store result storage test: buff_actor.refs.$(stat).hi int 1 run scoreboard players get #a test.big.hi
$execute store result storage test: buff_actor.refs.$(stat).lo int 1 run scoreboard players get #a test.big.lo
return 1
