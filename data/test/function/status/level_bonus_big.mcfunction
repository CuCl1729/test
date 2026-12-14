#> test:status/level_bonus_big
# test:status/level_bonus の、大きな数のステータスの1件。asset.level_growth.<stat>(32bit)× #lv test.temporary を
# 正確に test.level_bonus.<stat>.hi / lo にする(範囲を出たら上限か下限で止める)
# @context プレイヤー
# @input
#   macro {stat}
#       ステータス名
# @within
#   function test:consumable/heal
#   function test:status/level_bonus
$execute store result score #big_x test.temporary run data get storage test: asset.level_growth.$(stat)
scoreboard players operation #big_y test.temporary = #lv test.temporary
function test:big/mul_int
$scoreboard players operation @s test.level_bonus.$(stat).hi = #a test.big.hi
$scoreboard players operation @s test.level_bonus.$(stat).lo = #a test.big.lo
