#> test:smith/read_specials_loop
# @within
#   function test:smith/read_specials
#   function test:smith/read_specials_loop
execute unless data storage test: smith.q[0] run return 0
data modify storage test: smith.ea set value {bid:"",recipe:""}
data modify storage test: smith.ea.id set from storage test: smith.q[0].id
execute if data storage test: smith.q[0].buff.id run data modify storage test: smith.ea.bid set from storage test: smith.q[0].buff.id
execute if data storage test: smith.q[0].recipe run data modify storage test: smith.ea.recipe set from storage test: smith.q[0].recipe
data remove storage test: smith.q[0]
function test:smith/read_special_one with storage test: smith.ea
function test:smith/read_specials_loop
