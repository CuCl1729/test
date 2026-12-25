#> test:smith/fuse/enchants_loop
# @within
#   function test:smith/fuse/enchants
#   function test:smith/fuse/enchants_loop
execute unless data storage test: smith.nq[0] run return 0
function test:smith/fuse/enchant_one with storage test: smith.nq[0]
data remove storage test: smith.nq[0]
function test:smith/fuse/enchants_loop
