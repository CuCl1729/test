#> test:smith/fuse_specials_loop
# @within
#   function test:smith/fuse_specials
#   function test:smith/fuse_specials_loop
execute unless data storage test: smith.pq[0] run return 0
function test:smith/fuse_special_one with storage test: smith.pq[0]
data remove storage test: smith.pq[0]
function test:smith/fuse_specials_loop
