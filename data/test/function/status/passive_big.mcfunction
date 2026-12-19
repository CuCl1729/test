#> test:status/passive_big
# test:status/passive の大きな数のステータス(asset.big_stat)の版。受け身の取り分 P を
# #passive_p test.big.hi / lo に入れる。
#   プレイヤー: test.status.gear.<名前> + test.job_bonus.<名前> + test.level_bonus.<名前>(どれも .hi / .lo の組)
#   それ以外:   test.status.base.<名前>
# 合計が大きな数の範囲に収まったら 1、収まらなかったら 0 を返す(途中の値なので止めずに断る。
# test:big/add は止めるだけなので、止めたかどうかを #big_ok と #big_s で見る)
# @context 対象
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:consumable/heal
#   function test:status/compose_big
#   function test:status/passive

$execute store result score #passive_p test.big.hi run scoreboard players get @s test.status.base.$(status).hi
$execute store result score #passive_p test.big.lo run scoreboard players get @s test.status.base.$(status).lo
execute unless entity @s[type=player] run return 1

$execute store result score #passive_ok test.buff.work run function test:status/passive_base_big {status:"$(status)"}
execute if score #passive_ok test.buff.work matches 0 run return 0
$execute if entity @s[tag=job_stat_scale] run return run function test:status/scale/apply_big {to:"$(status)"}
return 1
