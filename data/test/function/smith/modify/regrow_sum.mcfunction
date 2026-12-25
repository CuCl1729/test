#> test:smith/modify/regrow_sum
# smith.q(サブステ)の grow の合計を #sm_total に足す
# @within
#   function test:smith/modify/regrow
#   function test:smith/modify/regrow_sum
execute unless data storage test: smith.q[0] run return 0
execute store result score #sm_v test.temporary run data get storage test: smith.q[0].grow
scoreboard players operation #sm_total test.temporary += #sm_v test.temporary
data remove storage test: smith.q[0]
function test:smith/modify/regrow_sum
