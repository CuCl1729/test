#> test:smith/fuse_enchants_loop
# @within
#   function test:smith/fuse_enchants
#   function test:smith/fuse_enchants_loop
execute unless data storage test: smith.nq[0] run return 0
function test:smith/fuse_enchant_one with storage test: smith.nq[0]
data remove storage test: smith.nq[0]
function test:smith/fuse_enchants_loop
