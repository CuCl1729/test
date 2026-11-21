#> test:smith/fuse_main_loop
# @within
#   function test:smith/fuse_main
#   function test:smith/fuse_main_loop
execute unless data storage test: smith.mq[0] run return 0
data modify storage test: smith.e set from storage test: smith.mq[0]
data remove storage test: smith.mq[0]
data modify storage test: smith.mk.type set from storage test: smith.e.type
function test:smith/fuse_main_one with storage test: smith.mk
function test:smith/fuse_main_loop
