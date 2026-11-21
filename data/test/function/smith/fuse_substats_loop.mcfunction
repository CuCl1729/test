#> test:smith/fuse_substats_loop
# @within
#   function test:smith/fuse_substats
#   function test:smith/fuse_substats_loop
execute unless data storage test: smith.sq[0] run return 0
data modify storage test: smith.e set from storage test: smith.sq[0]
data remove storage test: smith.sq[0]
function test:smith/fuse_substat_one with storage test: smith.e
function test:smith/fuse_substats_loop
