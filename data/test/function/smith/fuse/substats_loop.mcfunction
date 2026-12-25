#> test:smith/fuse/substats_loop
# @within
#   function test:smith/fuse/substats
#   function test:smith/fuse/substats_loop
execute unless data storage test: smith.sq[0] run return 0
data modify storage test: smith.e set from storage test: smith.sq[0]
data remove storage test: smith.sq[0]
function test:smith/fuse/substat_one with storage test: smith.e
function test:smith/fuse/substats_loop
