#> test:status/passive_base
# 変換(stat_scale)を足す前の「素の受け身の取り分」P_base を #passive_p test.buff.work に入れる。
#   test.status.gear.<名前> + test.job_bonus.<名前> + test.level_bonus.<名前>
# 大きな数のステータス(asset.big_stat)は test:status/passive_base_big が #passive_p test.big.hi / lo に入れる。
# 32bitに収まったら 1、収まらなかったら 0 を返す
# @context プレイヤー
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:consumable/heal
#   function test:status/passive
#   function test:status/scale/term
$execute if data storage test: asset.big_stat.$(status) run return run function test:status/passive_base_big {status:"$(status)"}

data modify storage test: buff_math.arg set value {a:0,b:0,c:0}
$execute store result storage test: buff_math.arg.a int 1 run scoreboard players get @s test.status.gear.$(status)
$execute store result storage test: buff_math.arg.b int 1 run scoreboard players get @s test.job_bonus.$(status)
$execute store result storage test: buff_math.arg.c int 1 run scoreboard players get @s test.level_bonus.$(status)
function test:buff/math/add3 with storage test: buff_math.arg
execute if score #math_ok test.buff.work matches 0 run return 0

scoreboard players operation #passive_p test.buff.work = #math_sum test.buff.work
return 1
