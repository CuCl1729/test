#> test:smith/write_hits_loop
# smith.q(特殊素材の記録)の命中時のものから、test.buff_on_hit を1件ずつ作る
# @within
#   function test:smith/write
#   function test:smith/write_hits_loop
execute unless data storage test: smith.q[0] run return 0
function test:smith/write_hit with storage test: smith.q[0]
data remove storage test: smith.q[0]
function test:smith/write_hits_loop
