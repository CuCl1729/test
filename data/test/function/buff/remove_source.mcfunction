#> test:buff/remove_source
# その付与元が掛けた段だけを外す(終了イベントは出る)。ほかの付与元や、ふつうに掛けた段は残る
# @context 対象
# @input
#   macro {id, key}
#       バフid / key: 外す付与元のキー(ほかのキーも渡ってくるが使わない)
# @within
#   function test:magic/field/leave_remove_ench_loop
#   function test:magic/field/leave_remove_loop
$data modify storage test: buff_runtime.arg set value {op:"remove_source",id:"$(id)",src:"$(key)"}
return run function test:buff/op
