#> test:battle/target/random_skip
# 候補(rp_cand)の先頭から #rp_k 人を外す
# @within
#   function test:battle/target/random_player
#   function test:battle/target/random_skip

execute if score #rp_k test.temporary matches ..0 run return 0
tag @a[tag=rp_cand,limit=1] remove rp_cand
scoreboard players remove #rp_k test.temporary 1
function test:battle/target/random_skip
