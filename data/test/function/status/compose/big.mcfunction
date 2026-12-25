#> test:status/compose/big
# test:status/compose の大きな数のステータス(asset.big_stat)の版。
#   test.status.<名前>.hi / lo = floor((P + A) × (10000 + M) / 10000)
#     P = test:status/passive/big、A = test.buff.<名前>.hi / lo、M = test.buff.m.<名前>(×10000。32bitのまま)
# 公開する合計なので、大きな数の範囲を出たら上限か下限で止める(途中の P が範囲を出たときだけ 0 を返し、前の値を残す)
# @context 対象
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:consumable/heal
#   function test:status/compose

$execute if entity @s[tag=job_zero.$(status)] run return run function test:status/compose/zero {status:"$(status)"}
# 血の契約のあいだ、最大MPは0のまま
$data modify storage test: compose_work.status set value "$(status)"
execute if score @s test.job.blood_rate matches 1.. if data storage test: compose_work{status:"mp_max"} run return run function test:status/compose/blood_mp_zero

$execute store result score #compose_p_ok test.buff.work run function test:status/passive/big {status:"$(status)"}
execute if score #compose_p_ok test.buff.work matches 0 run return 0
$execute store result score #compose_m test.buff.work run scoreboard players get @s test.buff.m.$(status)

# M=0 なら P + A。big/add は範囲を出たら止める
execute if score #compose_m test.buff.work matches 0 run scoreboard players operation #a test.big.hi = #passive_p test.big.hi
execute if score #compose_m test.buff.work matches 0 run scoreboard players operation #a test.big.lo = #passive_p test.big.lo
$execute if score #compose_m test.buff.work matches 0 store result score #b test.big.hi run scoreboard players get @s test.buff.$(status).hi
$execute if score #compose_m test.buff.work matches 0 store result score #b test.big.lo run scoreboard players get @s test.buff.$(status).lo
execute if score #compose_m test.buff.work matches 0 run function test:big/add
$execute if score #compose_m test.buff.work matches 0 run scoreboard players operation @s test.status.$(status).hi = #a test.big.hi
$execute if score #compose_m test.buff.work matches 0 run scoreboard players operation @s test.status.$(status).lo = #a test.big.lo
execute if score #compose_m test.buff.work matches 0 run return 1

# M≠0: 核へ P と A を参照で渡す(test:status/compose と同じ4項)。範囲を出ても核は止めた値を hi / lo に書くので、それを使う
data modify storage test: buff_eval.arg set value {terms:[{stat:"p",percent:10000},{stat:"a",percent:10000},{stat:"p",percent:0},{stat:"a",percent:0}],flat:0,refs:{p:{hi:0,lo:0},a:{hi:0,lo:0}},big:1b}
execute store result storage test: buff_eval.arg.refs.p.hi int 1 run scoreboard players get #passive_p test.big.hi
execute store result storage test: buff_eval.arg.refs.p.lo int 1 run scoreboard players get #passive_p test.big.lo
$execute store result storage test: buff_eval.arg.refs.a.hi int 1 run scoreboard players get @s test.buff.$(status).hi
$execute store result storage test: buff_eval.arg.refs.a.lo int 1 run scoreboard players get @s test.buff.$(status).lo
execute store result storage test: buff_eval.arg.terms[2].percent int 1 run scoreboard players get #compose_m test.buff.work
execute store result storage test: buff_eval.arg.terms[3].percent int 1 run scoreboard players get #compose_m test.buff.work
function test:buff/eval/signed

$execute store result score @s test.status.$(status).hi run data get storage test: buff_eval.result.hi
$execute store result score @s test.status.$(status).lo run data get storage test: buff_eval.result.lo
return 1
