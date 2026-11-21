#> test:mine/token/hit
# そのレア度の個数を1増やす
# @input
#   macro {rare}
#       当たったレア度(ほかのキーも渡ってくるが使わない)
# @within
#   function test:mine/token/pick_loop
#   function test:mine/token/roll

$scoreboard players add #ore_r$(rare) test.temporary 1
scoreboard players set #ore_hit test.temporary 1
