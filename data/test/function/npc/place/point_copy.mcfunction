#> test:npc/place/point_copy
# @input
#   macro {id}
#       NPC id
# @within function test:npc/place/point_load

$data modify storage test: npc_work.p set from storage test: asset.npc.$(id)
