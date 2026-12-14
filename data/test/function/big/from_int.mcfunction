#> test:big/from_int
# 32bitの整数 #big_x test.temporary を大きな数にして #a に入れる
# @within
#   function test:big/migrate/split
#   function test:buff/migrate_big/value
#   function test:buff/resource/value_int
#   function test:consumable/heal
#   function test:damage/pre_el
#   function test:enchant/extra_one
#   function test:equip/add_entry_big
#   function test:status/mp/spend
scoreboard players operation #a test.big.hi = #big_x test.temporary
scoreboard players operation #a test.big.hi /= #10000 test.constant
scoreboard players operation #a test.big.lo = #big_x test.temporary
scoreboard players operation #a test.big.lo %= #10000 test.constant
