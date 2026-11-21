#> test:smith/fuse_weapon_loop
# @within
#   function test:smith/fuse_weapon
#   function test:smith/fuse_weapon_loop
execute unless data storage test: smith.wq[0] run return 0
data modify storage test: smith.e set from storage test: smith.wq[0]
data remove storage test: smith.wq[0]
execute unless data storage test: smith.e{type:"aoe_angle"} unless data storage test: smith.e{type:"aoe_multiplier"} unless data storage test: smith.e{type:"aoe_mp_cost"} run function test:smith/fuse_weapon_one with storage test: smith.e
function test:smith/fuse_weapon_loop
