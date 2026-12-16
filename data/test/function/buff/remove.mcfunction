#> test:buff/remove
# そのバフの段を付与元にかかわらず全部外す(終了イベントは出る)
# @context 対象
# @input
#   macro {id}
#       外すバフの id
# @within function test:battle/enemy_ai/part/molt_loop
$data modify storage test: buff_runtime.arg set value {op:"remove",id:"$(id)"}
return run function test:buff/op
