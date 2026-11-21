#> test:debug/give_essences_id
# そのエッセンスの素材idを debug_work.give_arg.id に入れる
# @input
#   macro {id}
#       魔法作物のid
# @within function test:debug/give_essences_loop

$data modify storage test: debug_work.give_arg.id set from storage test: asset.magic_crop.$(id).essence
