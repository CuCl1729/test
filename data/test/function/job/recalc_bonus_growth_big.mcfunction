#> test:job/recalc_bonus_growth_big
# test:job/recalc_bonus_growth_entry の、大きな数のステータス(asset.big_stat)の版。
# #amount × #level test.job.work を正確に {hi,lo} にして test.job_bonus.<stat>.hi / lo に足す(範囲を出た合計は上限か下限で止める)
# @context 対象プレイヤー
# @input
#   macro {stat}
#       加算1件のステータス名
# @within function test:job/recalc_bonus_growth_entry
scoreboard players operation #big_x test.temporary = #amount test.job.work
scoreboard players operation #big_y test.temporary = #level test.job.work
function test:big/mul_int
$execute store result score #b test.big.hi run scoreboard players get @s test.job_bonus.$(stat).hi
$execute store result score #b test.big.lo run scoreboard players get @s test.job_bonus.$(stat).lo
function test:big/add
$scoreboard players operation @s test.job_bonus.$(stat).hi = #a test.big.hi
$scoreboard players operation @s test.job_bonus.$(stat).lo = #a test.big.lo
