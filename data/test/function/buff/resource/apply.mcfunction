#> test:buff/resource/apply
# 内部。的(@s)の上で動く。いま配られている仕事の資源行(heal / damage)を、
# 選ばれた単位ぶんまとめて一度だけ当てる。回復と防御無視(type:"true")は凍結された生の値をそのまま使う。
# 属性付きのダメージだけ、段ごとに軽減してから当てる(test:buff/resource/mitigate。会心・神秘・乱数は無い)。
# 量・残量・上限は大きな数。当てる量は min(単位の合計, 容量) で、合計は上限で止まる足し算なので桁あふれしない
# @within function test:buff/events/fire_at

data remove storage test: buff_resource
data modify storage test: buff_resource.arg set value {}
data modify storage test: buff_resource.arg.resource set from storage test: buff_event.row.resource
data modify storage test: buff_resource.arg.i set from storage test: buff_event.row.row
# 撃破者もこの軽減後の値で選ぶ(credit は buff_event.units を読む)
execute if data storage test: buff_event.row{kind:"damage"} unless data storage test: buff_event.row{type:"true"} run function test:buff/resource/mitigate with storage test: buff_event.row
data modify storage test: buff_resource.rest set from storage test: buff_event.units

function test:buff/resource/read with storage test: buff_resource.arg

# 足し込める量(容量)。回復は残りの容量、消耗は今の残量。上限はこの回では設定で変えられない
scoreboard players operation #a test.big.hi = #br_cur test.big.hi
scoreboard players operation #a test.big.lo = #br_cur test.big.lo
execute if data storage test: buff_event.row{kind:"heal"} run function test:buff/resource/room
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.lo 0
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.hi 0
scoreboard players operation #br_budget test.big.hi = #a test.big.hi
scoreboard players operation #br_budget test.big.lo = #a test.big.lo

# 選ばれた単位の合計(負の値は0)。当てる量 = min(合計, 容量)
scoreboard players set #br_sum test.big.hi 0
scoreboard players set #br_sum test.big.lo 0
execute if data storage test: buff_resource.rest[0] run function test:buff/resource/unit with storage test: buff_resource.arg
scoreboard players operation #a test.big.hi = #br_sum test.big.hi
scoreboard players operation #a test.big.lo = #br_sum test.big.lo
scoreboard players operation #b test.big.hi = #br_budget test.big.hi
scoreboard players operation #b test.big.lo = #br_budget test.big.lo
execute store result score #br_c test.buff.work run function test:big/cmp
execute if score #br_c test.buff.work matches 1 run scoreboard players operation #a test.big.hi = #b test.big.hi
execute if score #br_c test.buff.work matches 1 run scoreboard players operation #a test.big.lo = #b test.big.lo
execute if score #a test.big.hi matches 0 if score #a test.big.lo matches 0 run return 0

scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
scoreboard players operation #a test.big.hi = #br_cur test.big.hi
scoreboard players operation #a test.big.lo = #br_cur test.big.lo
execute if data storage test: buff_event.row{kind:"heal"} run function test:big/add
execute if data storage test: buff_event.row{kind:"damage",resource:"hp"} run function test:shield/absorb
execute if data storage test: buff_event.row{kind:"damage"} run function test:big/sub
scoreboard players operation #br_new test.big.hi = #a test.big.hi
scoreboard players operation #br_new test.big.lo = #a test.big.lo
function test:buff/resource/write with storage test: buff_resource.arg

# HPが「正から0へ」落ちたときだけ、功績を残して既存の死亡処理へ渡す。
# もう0だった的には届かないので、前の功績を上書きしない。MPの消耗では死なない
execute unless data storage test: buff_event.row{kind:"damage",resource:"hp"} run return 0
execute unless score #br_cur test.big.hi matches 1.. unless score #br_cur test.big.lo matches 1.. run return 0
execute if score #br_cur test.big.hi matches ..-1 run return 0
execute unless score #br_new test.big.hi matches 0 run return 0
execute unless score #br_new test.big.lo matches 0 run return 0
function test:buff/resource/credit
function test:damage/kill
