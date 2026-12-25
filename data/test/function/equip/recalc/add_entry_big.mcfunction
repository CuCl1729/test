#> test:equip/recalc/add_entry_big
# test:equip/recalc/add_entry の、大きな数で集計する種類(asset.big_add。test.equip.<type>.hi / lo)の版。
# 1つの部品の値 #equip_v は32bitのまま(範囲を出た合計は上限か下限で止める)
# @context プレイヤー
# @input
#   macro {type}
#       ステータスの種類(<名前>_add)
# @within function test:equip/recalc/add_entry
scoreboard players operation #big_x test.temporary = #equip_v test.temporary
function test:big/from_int
$execute store result score #b test.big.hi run scoreboard players get @s test.equip.$(type).hi
$execute store result score #b test.big.lo run scoreboard players get @s test.equip.$(type).lo
function test:big/add
$scoreboard players operation @s test.equip.$(type).hi = #a test.big.hi
$scoreboard players operation @s test.equip.$(type).lo = #a test.big.lo
