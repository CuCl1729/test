#> test:smith/fuse_actions_loop
# smith.aq(2本目の右クリックの技)を1件ずつ1本目に合わせる
# @within
#   function test:smith/fuse_actions_loop
#   function test:smith/fuse_specials
execute unless data storage test: smith.aq[0] run return 0
data modify storage test: smith.e set from storage test: smith.aq[0]
data remove storage test: smith.aq[0]
execute unless data storage test: smith.cd.test.weapon_actions run data modify storage test: smith.cd.test.weapon_actions set value []
execute unless data storage test: smith.e.special run data modify storage test: smith.cd.test.weapon_actions append from storage test: smith.e
execute if data storage test: smith.e.special run function test:smith/fuse_action_one with storage test: smith.e
function test:smith/fuse_actions_loop
