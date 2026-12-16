#> test:asset/enemy/grow_pct
# #big_p test.temporary = 100 + growth.<key> × #enemy_lv(レベル−1)。growth が無ければ 100
# @input
#   macro {id, key}
#       敵のid / growth のキー
# @within
#   function test:asset/enemy/grow_big
#   function test:asset/enemy/grow_int
$execute store result score #big_p test.temporary run data get storage test: asset.enemy.$(id).growth.$(key)
scoreboard players operation #big_p test.temporary *= #enemy_lv test.temporary
scoreboard players add #big_p test.temporary 100
