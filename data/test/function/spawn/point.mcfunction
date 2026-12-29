#> test:spawn/point
# @input
#   macro {id}
#       湧き場所(s<n>)
# @within function test:spawn/loop
$execute unless data storage test: spawn_world.point.$(id) run return 0
$data modify storage test: spawn_work.p set from storage test: spawn_world.point.$(id)
$data modify storage test: spawn_work.p.id set value "$(id)"
# 祭壇は、時間ではなく捧げ物で出す
execute if data storage test: spawn_work.p.altar run return run function test:altar/point with storage test: spawn_work.p
# レベルが入る前に置いた湧き場所はレベル1
execute unless data storage test: spawn_work.p.level run data modify storage test: spawn_work.p.level set value 1
data modify storage test: spawn_work.p.dim set value "action"
function test:spawn/check with storage test: spawn_work.p
data modify storage test: spawn_work.p.dim set value "turn"
function test:spawn/check with storage test: spawn_work.p
