#> test:altar/point
# 祭壇(altar の付いた湧き場所)を1つ、マップごとに見る
# @input
#   macro {altar}
# @within function test:spawn/point
data remove storage test: altar_work.def
$data modify storage test: altar_work.def set from storage test: asset.altar.$(altar)
execute unless data storage test: altar_work.def run return 0
data modify storage test: spawn_work.p.r set from storage test: asset.config.altar_radius
data modify storage test: spawn_work.p.dim set value "action"
function test:altar/check with storage test: spawn_work.p
data modify storage test: spawn_work.p.dim set value "turn"
function test:altar/check with storage test: spawn_work.p
