#> test:debug/give_gather_eggs
# 採取ポイントのエッグを、採取物の全種類(asset.gather_ids)ぶん渡す
# @context プレイヤー
# @within function test:debug/menu/page/gather
data modify storage test: debug_work.give_queue set from storage test: asset.gather_ids
function test:debug/give_gather_eggs_loop
